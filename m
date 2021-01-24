From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: does not work with Linux 5.4 kernel (on NixOS)
Date: Sun, 24 Jan 2021 20:51:06 +0000
Message-ID: <97406.c766429743@nixpkgs.nixlore.dev>
In-Reply-To: <97406@nixpkgs.nixlore.dev>
References: <97406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97406#issuecomment-766429743
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just bumped into this.

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 20.09.20210123.a058d00 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-20.09.2538.0cfd08f4881, nixos-hardware"`
 - channels(asymmetric): `"home-manager-20.09, nixos-unstable-21.03pre262020.f211631c1cb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
