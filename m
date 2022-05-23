From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.17 -> 5.18
Date: Mon, 23 May 2022 21:15:52 +0000
Message-ID: <174187.c1135145196@nixpkgs.nixlore.dev>
In-Reply-To: <174187@nixpkgs.nixlore.dev>
References: <174187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174187#issuecomment-1135145196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Build test against direct reverse dependencies: `apparmor-bin-utils apparmor-parser apparmor-utils audacity audacity-gtk2 audacity-gtk3 audit autofs5 ceph ceph-dev dbus-broker duperemove envoy gfxtablet glibcLocales glibc_memusage ike input-utils jujuutils klibc libapparmor libceph librseq linuxptp musl mythtv oprofile sc-controller steamcontroller systemd systemdMinimal systemdStage1 systemdStage1Network tenacity trafficserver uclibc udev`

Failed packages:
- [x] librseq: https://github.com/NixOS/nixpkgs/pull/174192
- [x] lirc: https://github.com/NixOS/nixpkgs/pull/174613
