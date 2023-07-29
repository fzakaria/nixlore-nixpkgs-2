From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start via `steam.desktop` when `PrefersNonDefaultGPU=true` is present
Date: Sat, 29 Jul 2023 22:14:20 +0000
Message-ID: <246007.c1656930572@nixpkgs.nixlore.dev>
In-Reply-To: <246007@nixpkgs.nixlore.dev>
References: <246007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246007#issuecomment-1656930572
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an Optimus laptop, can confirm. When I have NVIDIA drivers disabled (I use two boot profiles), Steam's GUI crashes on start like described, but works perfectly fine from CLI. When drivers are enabled, Steam works from the desktop file.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.05 (Stoat), 23.05.2385.48e82fe1b1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
