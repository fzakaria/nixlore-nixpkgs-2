From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Sat, 27 Aug 2022 00:36:12 +0000
Message-ID: <172731.rc956511691@nixpkgs.nixlore.dev>
In-Reply-To: <172731.rc955945180@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev> <172731.rc955945180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r956511691
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-pallets-theme/default.nix b/pkgs/development/python-modules/sphinx-pallets-theme/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, sphinx, packaging }:
> +
> +buildPythonPackage rec {
> +  pname = "Pallets-Sphinx-Themes";

You want me to patch `setup.py`, like this?https://github.com/NixOS/nixpkgs/pull/172731/commits/06d98e1f073d6bc36207b82fbe38e4fa1cba974d

It will break reverse dependencies. I already lower-cased pname, directory name and attribute name.
