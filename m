From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Mon, 29 Aug 2022 23:14:06 +0000
Message-ID: <172731.rc957866250@nixpkgs.nixlore.dev>
In-Reply-To: <172731.rc955945180@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev> <172731.rc955945180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r957866250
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

The commit message is still wrong, and so are the attribute name and the directory name.
