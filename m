From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vyper: init at 0.2.8
Date: Wed, 25 Nov 2020 03:35:05 +0000
Message-ID: <104758.rc530086383@nixpkgs.nixlore.dev>
In-Reply-To: <104758.rc529585973@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev> <104758.rc529585973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758#discussion_r530086383
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -0,0 +1,68 @@
> +{ stdenv, lib, python3, fetchPypi, git, python3Packages }:
> +
> +python3.pkgs.buildPythonPackage rec {

Thanks.
