From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python310Packages.jupyter-book: init at 0.13.0
Date: Sun, 21 Aug 2022 01:34:41 +0000
Message-ID: <179773.rc950771612@nixpkgs.nixlore.dev>
In-Reply-To: <179773.rc950759175@nixpkgs.nixlore.dev>
References: <179773@nixpkgs.nixlore.dev> <179773.rc950759175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179773#discussion_r950771612
X-GitHub-Login: marsam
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

because building it from source is a bit complicated, it needs `webpack` and other node packages
