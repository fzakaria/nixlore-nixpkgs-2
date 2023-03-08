From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghcHEAD: 9.7.20221224 -> 9.7.20230217
Date: Wed, 08 Mar 2023 06:52:31 +0000
Message-ID: <217168.rc1129035077@nixpkgs.nixlore.dev>
In-Reply-To: <217168.patch.8620735b16de@nixpkgs.nixlore.dev>
References: <217168@nixpkgs.nixlore.dev> <217168.patch.8620735b16de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217168#discussion_r1129035077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -329,6 +329,6 @@ rec {
>  
>    # Ghcjs
>    ghcjs = {
> -    config = "js-unknown-ghcjs";
> +    config = "javascript-unknown-ghcjs";

```suggestion
    # See https://gitlab.haskell.org/ghc/ghc/-/commit/6636b670233522f01d002c9b97827d00289dbf5c
    config = "javascript-unknown-ghcjs";
```
