From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/filesystems: utillinux -> util-linux
Date: Mon, 17 May 2021 13:11:31 +0000
Message-ID: <123360.c842312395@nixpkgs.nixlore.dev>
In-Reply-To: <123360@nixpkgs.nixlore.dev>
References: <123360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123360#issuecomment-842312395
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this! There seems to be other instances of this in nixpkgs, though?

```
nixos/modules/security/apparmor.nix
136:          logger = ${pkgs.utillinux}/bin/logger

pkgs/development/haskell-modules/hackage-packages.nix
114598:     , time-locale-compat, unordered-containers, utillinux, vector, wai
114622:       testToolDepends = [ utillinux ];
114627:     }) {inherit (pkgs) utillinux;};
```
