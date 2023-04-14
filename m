From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Finally remove extraConfig
Date: Fri, 14 Apr 2023 12:31:23 +0000
Message-ID: <226141.rc1166779461@nixpkgs.nixlore.dev>
In-Reply-To: <226141.patch.cc55cd6ab74b@nixpkgs.nixlore.dev>
References: <226141@nixpkgs.nixlore.dev> <226141.patch.cc55cd6ab74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226141#discussion_r1166779461
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -112,38 +113,67 @@ let
> [...]
>          example = "read";
>        };
> -
>      };
>    };
> 
> -  siteOpts = { config, lib, name, ... }:
> +  # Lite re-implementation of mkRenamedOptionModule and doRename so that we can show the full path

Any reason to _not_ merge this into the primary implementation of `mkRenamedOptionModule`?
