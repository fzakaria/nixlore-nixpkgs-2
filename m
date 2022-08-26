From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Fri, 26 Aug 2022 23:46:48 +0000
Message-ID: <172731.rc956501091@nixpkgs.nixlore.dev>
In-Reply-To: <172731.rc955945180@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev> <172731.rc955945180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r956501091
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-pallets-theme/default.nix b/pkgs/development/python-modules/sphinx-pallets-theme/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, sphinx, packaging }:
> +
> +buildPythonPackage rec {
> +  pname = "Pallets-Sphinx-Themes";

The value of the name field in the call to setup is the name on pypi. The pname should reflect that.
