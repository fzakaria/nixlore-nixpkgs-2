From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adjusttext: init at 0.7.3
Date: Sun, 12 Sep 2021 20:21:54 +0000
Message-ID: <137462.rc706894297@nixpkgs.nixlore.dev>
In-Reply-To: <137462.rc706805049@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev> <137462.rc706805049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462#discussion_r706894297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adjustText/default.nix b/pkgs/development/python-modules/adjustText/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, numpy
> +, matplotlib
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "adjustText";

That is actually not true. New python packages in nixpkgs need to follow pep503 and the attr, pname and directory name must all be pep503 conform. The project name on pypi gets usually all lower cased and all underscores and dots are replaced with a minus.
