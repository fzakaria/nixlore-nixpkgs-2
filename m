From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add changelog argument to Haskell generic-builder.nix
Date: Sun, 11 Apr 2021 22:51:21 +0000
Message-ID: <118911.rc611256966@nixpkgs.nixlore.dev>
In-Reply-To: <118911.rc610865420@nixpkgs.nixlore.dev>
References: <118911@nixpkgs.nixlore.dev> <118911.rc610865420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118911#discussion_r611256966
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

Yeah, don't add whitespace which is not necessary and decreases readability.
