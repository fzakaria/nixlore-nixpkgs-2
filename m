From: "0xnook" <0xnook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 23 Jun 2022 16:14:05 +0000
Message-ID: <175379.rc905221875@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc905220496@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc905220496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r905221875
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "framesh";
> +  version = "0.5.0-beta.19";
> +  name = "${pname}-${version}";

it is used for symlinking the binary name, but can get rid of the variable declaration
