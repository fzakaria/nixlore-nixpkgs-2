From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: init at 0.8.0
Date: Fri, 01 Sep 2023 13:52:52 +0000
Message-ID: <252778.rc1313059249@nixpkgs.nixlore.dev>
In-Reply-To: <252778.patch.dcca536d149a@nixpkgs.nixlore.dev>
References: <252778@nixpkgs.nixlore.dev> <252778.patch.dcca536d149a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252778#discussion_r1313059249
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
> @@ -0,0 +1,60 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper

```suggestion
, makeBinaryWrapper
```
