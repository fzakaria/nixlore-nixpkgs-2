From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix homepage
Date: Wed, 29 Dec 2021 01:23:34 +0000
Message-ID: <152479.rc776119510@nixpkgs.nixlore.dev>
In-Reply-To: <152479.patch.4892198bc873@nixpkgs.nixlore.dev>
References: <152479@nixpkgs.nixlore.dev> <152479.patch.4892198bc873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152479#discussion_r776119510
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A thin layer of graphic data types";
> -    homepage = "https://ebassi.github.com/graphene";
> +    homepage = "https://github.com/ebassi/graphene";

```suggestion
    homepage = "https://ebassi.github.io/graphene/";
```
