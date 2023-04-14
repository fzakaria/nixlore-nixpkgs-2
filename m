From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dokuwiki: Finally remove extraConfig
Date: Fri, 14 Apr 2023 13:46:12 +0000
Message-ID: <226141.rc1166856601@nixpkgs.nixlore.dev>
In-Reply-To: <226141.rc1166779461@nixpkgs.nixlore.dev>
References: <226141@nixpkgs.nixlore.dev> <226141.rc1166779461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226141#discussion_r1166856601
X-GitHub-Login: AndersonTorres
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

It should be more explicit on the comment. Something like "the functionality X is not provided by the current implementation of Y".
