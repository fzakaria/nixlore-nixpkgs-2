From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 6.18 -> 6.19
Date: Thu, 02 Feb 2023 00:15:30 +0000
Message-ID: <212982.rc1093872278@nixpkgs.nixlore.dev>
In-Reply-To: <212982.rc1093724904@nixpkgs.nixlore.dev>
References: <212982@nixpkgs.nixlore.dev> <212982.rc1093724904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212982#discussion_r1093872278
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -69,12 +69,15 @@ let
> [...]
> +    greenlet
>    ];
>  
>    # keep the scope, as it is used throughout the derivation and tests
>    # this also makes potential future overrides easier
>    pythonPackages = python3.pkgs.overrideScope (final: prev: rec {
> -    # flask 2.2 is incompatible with pgadmin 6.18
> +    # flask 2.2 is incompatible with pgadmin 6.19

I tested them and they are still incompatible
