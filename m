From: "erplsf" <erplsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig build run` fails on auto-generated starter code
Date: Thu, 28 Jul 2022 09:45:13 +0000
Message-ID: <182416.c1197914064@nixpkgs.nixlore.dev>
In-Reply-To: <182416@nixpkgs.nixlore.dev>
References: <182416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182416#issuecomment-1197914064
X-GitHub-Login: erplsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, i pull from latest `nixos-unstable` branch, here's my info:
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.11 (Raccoon), 22.11.20220726.ce49cb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(dot): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
