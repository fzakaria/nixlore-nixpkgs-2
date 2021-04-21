From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.kaitaistruct: add compression functionality
Date: Wed, 21 Apr 2021 05:04:17 +0000
Message-ID: <119992.rc617202150@nixpkgs.nixlore.dev>
In-Reply-To: <119992.rc617127617@nixpkgs.nixlore.dev>
References: <119992@nixpkgs.nixlore.dev> <119992.rc617127617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119992#discussion_r617202150
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaitaistruct/default.nix b/pkgs/development/python-modules/kaitaistruct/default.nix
> @@ -1,5 +1,19 @@
> -{ lib, buildPythonPackage, fetchPypi }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, fetchFromGitHub
> +, withCompress ? false

Agreed. I don't even think we need to make this an option.
