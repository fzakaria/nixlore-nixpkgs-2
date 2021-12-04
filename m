From: "tournemire" <tournemire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Sat, 04 Dec 2021 12:09:02 +0000
Message-ID: <147840.c986017155@nixpkgs.nixlore.dev>
In-Reply-To: <147840@nixpkgs.nixlore.dev>
References: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840#issuecomment-986017155
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce using the command above.

nix-info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(deltadelta): `"home-manager, nixos-unstable-22.05pre333986.73369f8d086"`
 - channels(root): `"nixos-22.05pre333986.73369f8d086"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
