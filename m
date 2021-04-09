From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add changelog argument to Haskell generic-builder.nix
Date: Fri, 09 Apr 2021 19:39:06 +0000
Message-ID: <118911.rc610865420@nixpkgs.nixlore.dev>
In-Reply-To: <118911.patch.b72ac04a8cee@nixpkgs.nixlore.dev>
References: <118911@nixpkgs.nixlore.dev> <118911.patch.b72ac04a8cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118911#discussion_r610865420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/purescript/spago/default.nix b/pkgs/development/tools/purescript/spago/default.nix
> @@ -16,6 +16,8 @@ let
>          maintainers = (oldAttrs.maintainers or []) ++ [
>            lib.maintainers.cdepillabout
>          ];
> +        changelog =
> +          "https://github.com/purescript/spago/releases/tag/${oldAttrs.version}";

We do not have a 80 characters line limit. :)
