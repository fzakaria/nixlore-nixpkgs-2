From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gifski: fix build
Date: Sat, 18 Jun 2022 23:40:36 +0000
Message-ID: <178147.rc901027037@nixpkgs.nixlore.dev>
In-Reply-To: <178147.patch.1fc4712f15ea@nixpkgs.nixlore.dev>
References: <178147@nixpkgs.nixlore.dev> <178147.patch.1fc4712f15ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178147#discussion_r901027037
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -938,6 +938,21 @@ let
>    ];
>  
>    otherOverrides = old: new: {
> +    gifski = old.gifski.overrideDerivation( attrs: rec {

```suggestion
    gifski = old.gifski.overrideDerivation (attrs: {
```
