From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CuboCore.packages: added
Date: Wed, 11 Aug 2021 08:58:00 +0000
Message-ID: <133118.rc686637441@nixpkgs.nixlore.dev>
In-Reply-To: <133118.patch.912c2f40fcf4@nixpkgs.nixlore.dev>
References: <133118@nixpkgs.nixlore.dev> <133118.patch.912c2f40fcf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133118#discussion_r686637441
X-GitHub-Login: SuperSandro2000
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

```suggestion
    inherit newScope lxqt lib libsForQt5;
```
