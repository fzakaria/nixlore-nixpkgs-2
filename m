From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start synology-drive-client anymore
Date: Thu, 15 Sep 2022 15:41:42 +0000
Message-ID: <191125.c1248279606@nixpkgs.nixlore.dev>
In-Reply-To: <191125@nixpkgs.nixlore.dev>
References: <191125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191125#issuecomment-1248279606
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing different versions of the package (from stable, unstable), but everything seems to work fine for me...
My system info:
```
❯ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.6, NixOS, 22.11 (Raccoon), 22.11.20220902.21de2b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-21.11pre324423.34ad3ffe08a, nixpkgs-21.11pre325327.30f73c6493b"`
 - channels(moritz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 
 I'll try using 22.05 as my systems nixpkgs flake input to see if this breaks my synology drive :pray:
 If it is not too much hassle for you, could you try using unstable to build your whole system to see if that does something?
