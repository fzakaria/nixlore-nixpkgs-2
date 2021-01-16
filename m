From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 17:56:35 +0000
Message-ID: <109553.rc558984325@nixpkgs.nixlore.dev>
In-Reply-To: <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558984325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -89,10 +117,24 @@ let
> [...]
> +          };
> +        };
>  
>        elm-verify-examples = patchBinwrap [elmi-to-json]
> -        nodePkgs.elm-verify-examples;
> +        nodePkgs.elm-verify-examples // {
> +          meta = with stdenv.lib; {
> +            description = "Verify examples in your docs.";

```suggestion
            description = "Verify examples in your docs";
```
