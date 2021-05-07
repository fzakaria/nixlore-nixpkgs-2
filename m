From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412
Date: Fri, 07 May 2021 20:49:26 +0000
Message-ID: <122103.c834765786@nixpkgs.nixlore.dev>
In-Reply-To: <122103@nixpkgs.nixlore.dev>
References: <122103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122103#issuecomment-834765786
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122103` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- arc-theme
```
       > Running custom install script '/nix/store/68c5b0h2w2ab57sbas1b4m073ik8hlm5-bash-4.4-p23/bin/sh -c install -D -t $MESON_INSTALL_DESTDIR_PREFIX/share/themes/Arc-Lighter/xfwm4 /build/source/build/common/xfwm4/light/bottom-right-active.png'
       > Running custom install script '/nix/store/68c5b0h2w2ab57sbas1b4m073ik8hlm5-bash-4.4-p23/bin/sh -c install -D -t $MESON_INSTALL_DESTDIR_PREFIX/share/themes/Arc-Lighter/xfwm4 /build/source/build/common/xfwm4/light/bottom-right-inactive.png'
       > install: cannot stat 'AUTHORS': No such file or directory
       For full logs, run 'nix log /nix/store/32v1d48w0izkj3ps7pf0191252pb80dp-arc-theme-20210412.drv'.
error: 1 dependencies of derivation '/nix/store/rn1ygighgcnzb73g8a93ah4jc3vfchwz-review-shell.drv' failed to build
```
