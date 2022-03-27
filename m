From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Sun, 27 Mar 2022 08:08:26 +0000
Message-ID: <160343.c1079878157@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1079878157
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] This PR still broke `inkscape` on *-darwin, in case someone had an idea... I understand it's hard without access to an Apple device.  (maybe it's stricter clang or something)

  This is now blocking `nixpkgs-unstable` channel.  x86 log: https://hydra.nixos.org/log/1iwkyrrjm824lxc4jxii4j5i4c9c4ak0-inkscape-1.1.2.drv
