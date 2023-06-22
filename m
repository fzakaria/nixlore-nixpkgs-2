From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php83: init at 8.3.0alpha2
Date: Thu, 22 Jun 2023 10:27:01 +0000
Message-ID: <239151.rc1238328466@nixpkgs.nixlore.dev>
In-Reply-To: <239151.rc1238326148@nixpkgs.nixlore.dev>
References: <239151@nixpkgs.nixlore.dev> <239151.rc1238326148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239151#discussion_r1238328466
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.3.nix b/pkgs/development/interpreters/php/8.3.nix
> @@ -0,0 +1,56 @@
> +{ callPackage, fetchurl, ... }@_args:
> +
> +let
> +  base = (callPackage ./generic.nix (_args // {
> +    version = "8.3.0-alpha2";
> +  })).overrideAttrs (oldAttrs: {
> +    src = (fetchurl {

Fixed.
