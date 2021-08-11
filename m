From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CuboCore.packages: added
Date: Wed, 11 Aug 2021 09:10:41 +0000
Message-ID: <133118.rc686646933@nixpkgs.nixlore.dev>
In-Reply-To: <133118.rc686637441@nixpkgs.nixlore.dev>
References: <133118@nixpkgs.nixlore.dev> <133118.rc686637441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133118#discussion_r686646933
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12665,6 +12647,16 @@ in
> [...]
>    ### END OF LUA
>  
> +  ### CuboCore
> +  CuboCore = recurseIntoAttrs (import ./cubocore-packages.nix {
> +    inherit newScope;
> +    inherit lxqt;
> +    inherit lib;
> +    inherit libsForQt5;

Ok.
