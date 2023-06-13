From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Tue, 13 Jun 2023 08:41:55 +0000
Message-ID: <231940.rc1227758822@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1194073143@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1194073143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1227758822
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -70,6 +84,66 @@
> [...]
> +      };
> +
> +      /*
> +        https://flake.parts
> +        Maintainer: @roberth
> +      */
> +      flakeModules = {
> +        pkgs = { flake-parts-lib, ... }: {

I've removed the flake-parts module for now. Flake-parts users will still be able to use the generic pkgs module.
