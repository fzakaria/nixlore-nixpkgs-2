From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghcHEAD: 9.7.20221224 -> 9.7.20230217
Date: Wed, 08 Mar 2023 15:29:42 +0000
Message-ID: <217168.rc1129624054@nixpkgs.nixlore.dev>
In-Reply-To: <217168.rc1129035077@nixpkgs.nixlore.dev>
References: <217168@nixpkgs.nixlore.dev> <217168.rc1129035077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217168#discussion_r1129624054
X-GitHub-Login: sternenseemann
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

Good idea, done.
