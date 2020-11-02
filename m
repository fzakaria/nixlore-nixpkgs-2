From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_telepathy-idle:_0.2.0_=E2=86=92_0.2.2?=
Date: Mon, 02 Nov 2020 16:20:48 +0000
Message-ID: <102449.c720574355@nixpkgs.nixlore.dev>
In-Reply-To: <102449@nixpkgs.nixlore.dev>
References: <102449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102449#issuecomment-720574355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnome3.polari
- telepathy-idle

telepathy
```
unpacking sources
unpacking source archive /nix/store/f9pbrxgzcvv4xf53vjzpyrsl8k3zkhvf-telepathy-idle-0.2.2.tar.gz
source root is telepathy-idle-0.2.2
setting SOURCE_DATE_EPOCH to timestamp 1604246367 of file telepathy-idle-0.2.2/ChangeLog
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/lib --libexecdir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/libexec         --bindir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/bin --sbindir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/sbin         --includedir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/include         --mandir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/share/man --infodir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/share/info         --localedir=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/5sny15sfa3sgv1p2bx9sbkqk9x99cksp-telepathy-idle-0.2.2 -Dtwisted_tests=false

ERROR: Neither directory contains a build file meson.build.
```
