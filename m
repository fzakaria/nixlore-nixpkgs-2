From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.3 -> 6.4
Date: Mon, 26 Jun 2023 22:21:24 +0000
Message-ID: <240013.c1608399140@nixpkgs.nixlore.dev>
In-Reply-To: <240013@nixpkgs.nixlore.dev>
References: <240013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240013#issuecomment-1608399140
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to draft before I run more extensive tests. So far minimal build of `stdenv` succeeds.

- [x] `stdenv`
- [x] `system`
- [x] direct reverse dependencies: `apparmor-bin-utils apparmor-parser apparmor-utils audacity audit autofs5 ceph ceph-dev dbus-broker duperemove envoy gfxtablet glibcInfo glibcLocales glibcLocalesUtf8 glibc_memusage input-utils jujuutils klibc libapparmor libceph librseq linuxHeaders linuxptp multipath-tools musl mythtv nbd oprofile sc-controller steamcontroller stratovirt systemd systemdMinimal systemdStage1 systemdStage1Network tenacity trafficserver uclibc uclibc-ng udev`
