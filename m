From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Fri, 04 Aug 2023 07:44:55 +0000
Message-ID: <247042.rc1284096230@nixpkgs.nixlore.dev>
In-Reply-To: <247042.patch.9b37472209d8@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.patch.9b37472209d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1284096230
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
> @@ -0,0 +1,18 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

```suggestion
```
we try to avoid `with lib;` in a global scope
