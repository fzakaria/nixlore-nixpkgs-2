From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder ... failed to produce output path for output 'out' when building sytemd service
Date: Sun, 10 Apr 2022 15:35:27 +0000
Message-ID: <168112.c1094298444@nixpkgs.nixlore.dev>
In-Reply-To: <168112@nixpkgs.nixlore.dev>
References: <168112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168112#issuecomment-1094298444
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a similar error for dunst.service.  I thus disabled dunst but then got the same error for the fcitx service so it looks like something systematic
```
error: builder for '/nix/store/sbdpbxxnkbn19d7z2xrkicymka2llhdy-fcitx5-daemon.service.drv' failed to produce output path for output 'out' at '/nix/store/sbdpbxxnkbn19d7z2xrkicymka2llhdy-fcitx5-daemon.service.drv.chroot/nix/store/qnkqm72q1mndfbm3b3qzxkj4nls5hs5z-fcitx5-daemon.service'
note: keeping build directory '/tmp/nix-build-flameshot.service.drv-0'
note: keeping build directory '/tmp/nix-build-fcitx5-daemon.service.drv-0'
error: 1 dependencies of derivation '/nix/store/0lq0bwyx1vzc7jn5s1zk5k7rkay01gv2-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/npk642ny6n611m71ya6him726l0cnxxc-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vj2dszmkn7q2i5lqks48pj79nscgazfn-unit-home-manager-teto.service.drv' failed to build
note: keeping build directory '/tmp/nix-build-gitlab-runner-configure.drv-0'
note: keeping build directory '/tmp/nix-build-firewall-reload.drv-0'
error: 1 dependencies of derivation '/nix/store/i19jfza0c8n8nrhi4kp8jf0df8iibsnv-system-units.drv' failed to build
note: keeping build directory '/tmp/nix-build-full.desktop.drv-0'
note: keeping build directory '/tmp/nix-build-fc-cache.drv-0'
error: 1 dependencies of derivation '/nix/store/4h39dmk1m8hr78csqxi0bzyf0az875l4-etc.drv' failed to build
note: keeping build directory '/tmp/nix-build-install-grub.pl.drv-0'
note: keeping build directory '/tmp/nix-build-initrd-fsinfo.drv-0'
note: keeping build directory '/tmp/nix-build-i3lock-2.13.drv-0'
note: keeping build directory '/tmp/nix-build-grub-config.xml.drv-0'
error: 1 dependencies of derivation '/nix/store/qpvwfabswbzhmrzqxj2vlfzi8kw4165a-nixos-system-jedha-22.05.20220410.dirty.drv' failed to build
```
