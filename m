From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python310Packages.jupyter-book: init at 0.13.0
Date: Sat, 20 Aug 2022 23:29:20 +0000
Message-ID: <179773.rc950759175@nixpkgs.nixlore.dev>
In-Reply-To: <179773.patch.50825202d73b@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev> <179773.patch.50825202d73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773#discussion_r950759175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydata-sphinx-theme/default.nix b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, packaging
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pydata-sphinx-theme";
> +  version = "0.8.1";
> +
> +  format = "wheel";

Why are we fetching a wheel here?
