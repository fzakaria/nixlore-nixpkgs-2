From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python310Packages.jupyter-book: init at 0.13.0
Date: Sat, 20 Aug 2022 23:30:01 +0000
Message-ID: <179773.rc950759608@nixpkgs.nixlore.dev>
In-Reply-To: <179773.patch.2c4c660dc6b0@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev> <179773.patch.2c4c660dc6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773#discussion_r950759608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-book-theme";
> +  version = "0.3.2";
> +
> +  format = "wheel";

Why are we fetching a wheel here?
