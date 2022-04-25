From: "liuhh666233" <liuhh666233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.imbox: init at 0.1.0
Date: Mon, 25 Apr 2022 08:28:02 +0000
Message-ID: <170213.rc857378534@nixpkgs.nixlore.dev>
In-Reply-To: <170213.rc857343162@nixpkgs.nixlore.dev>
References: <170213@nixpkgs.nixlore.dev> <170213.rc857343162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170213#discussion_r857378534
X-GitHub-Login: liuhh666233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbox/default.nix b/pkgs/development/python-modules/imbox/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, setuptools, chardet }:
> +
> +buildPythonPackage rec {
> +  pname = "imbox";
> +  version = "0.1.0";

Sorry
