From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phan: init at 5.4.1
Date: Wed, 28 Dec 2022 10:06:48 +0000
Message-ID: <208084.rc1058232500@nixpkgs.nixlore.dev>
In-Reply-To: <208084.patch.c8443f71d1fd@nixpkgs.nixlore.dev>
References: <208084@nixpkgs.nixlore.dev> <208084.patch.c8443f71d1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208084#discussion_r1058232500
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
> @@ -0,0 +1,46 @@
> +{
> +  fetchurl,
> +  lib,
> +  makeWrapper,
> +  mkDerivation,
> +  php,
> +}: let

```suggestion
{ fetchurl
, lib
, makeWrapper
, mkDerivation
, php
}:
let
```
