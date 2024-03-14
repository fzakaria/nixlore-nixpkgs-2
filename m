From: "shapr" <shapr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot find a GRUB drive for /dev/sda1. Check your device.map.
Date: Thu, 14 Mar 2024 02:12:03 +0000
Message-ID: <227296.c1996264586@nixpkgs.nixlore.dev>
In-Reply-To: <227296@nixpkgs.nixlore.dev>
References: <227296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227296#issuecomment-1996264586
X-GitHub-Login: shapr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this exact same error on a NixOS VPS from gandi.net, I've added my info:
```
nix-shell -p nix-info --run "nix-info -m"
these 4 paths will be fetched (0.71 MiB download, 9.84 MiB unpacked):
  /nix/store/2q1x5hazpr8yf5hh0pj09nmz94sc7q81-file-5.44
  /nix/store/ik9ibmq0rbznwyj6472lv2ab0c397lhy-gnumake-4.4.1
  /nix/store/5rbqiz11vagap5fsk3vw8fgznw6vxyrh-patchelf-0.15.0
  /nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux
copying path '/nix/store/5rbqiz11vagap5fsk3vw8fgznw6vxyrh-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ik9ibmq0rbznwyj6472lv2ab0c397lhy-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2q1x5hazpr8yf5hh0pj09nmz94sc7q81-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.5060.617579a78725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
