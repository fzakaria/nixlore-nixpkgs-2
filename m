From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpass: init at 0.5.0
Date: Mon, 28 Mar 2022 07:15:46 +0000
Message-ID: <161195.rc836117582@nixpkgs.nixlore.dev>
In-Reply-To: <161195.rc835904615@nixpkgs.nixlore.dev>
References: <161195@nixpkgs.nixlore.dev> <161195.rc835904615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161195#discussion_r836117582
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ffpass/default.nix b/pkgs/tools/security/ffpass/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, python37Packages
> +}:
> +
> +python37Packages.callPackage ({ buildPythonPackage }:
> +  buildPythonPackage rec {

Sorry, I will clean this up.
