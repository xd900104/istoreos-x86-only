#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# 清理旧的 src-git 行，防止重复
sed -i '/^src-git/d' feeds.conf.default

# 适配 23.05
echo 'src-git packages https://github.com/openwrt/packages.git;openwrt-23.05' >> feeds.conf.default
echo 'src-git luci https://github.com/openwrt/luci.git;openwrt-23.05' >> feeds.conf.default
echo 'src-git openclash https://github.com/vernesong/OpenClash.git' >> feeds.conf.default

./scripts/feeds update -a
./scripts/feeds install -a
t
