From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Refactor to have the different versions as separate files
Date: Thu, 05 Nov 2020 11:54:31 +0000
Message-ID: <102818.rc517995033@nixpkgs.nixlore.dev>
In-Reply-To: <102818.patch.b62b76b78bfc@nixpkgs.nixlore.dev>
References: <102818@nixpkgs.nixlore.dev> <102818.patch.b62b76b78bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102818#discussion_r517995033
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/7.3.nix b/pkgs/development/interpreters/php/7.3.nix
> @@ -0,0 +1,20 @@
> +{ callPackage, lib, stdenv, nixosTests }@_args:
> +
> +let
> +  generic = (import ./generic.nix) _args;
> +
> +  php74base = callPackage generic (_args // {

Typo: `php73base`
