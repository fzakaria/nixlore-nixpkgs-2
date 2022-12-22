From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 03:40:13 +0000
Message-ID: <207115.rc1055058018@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054889161@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054889161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055058018
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pki-core/default.nix b/pkgs/development/python-modules/pki-core/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, lib, fetchurl, buildPythonPackage, sphinx, rpmextract, requests,
> +  six }:
> +
> +buildPythonPackage rec {

Removed pki-core entirely, as it is not in use.
