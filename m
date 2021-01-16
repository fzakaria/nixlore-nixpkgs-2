From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 17:56:48 +0000
Message-ID: <109553.rc558984376@nixpkgs.nixlore.dev>
In-Reply-To: <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558984376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -111,17 +153,51 @@ let
> [...]
> +          };
> +        };
>  
>        elm-review = patchBinwrap [elmRustPackages.elm-json]
> -        nodePkgs.elm-review;
> +        nodePkgs.elm-review // {
> +          meta = with stdenv.lib; {
> +            description = "Analyzes Elm projects, to help find mistakes before your users find them.";

```suggestion
            description = "Analyzes Elm projects, to help find mistakes before your users find them";
```
