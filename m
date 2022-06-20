From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Mon, 20 Jun 2022 13:45:19 +0000
Message-ID: <147378.rc901679156@nixpkgs.nixlore.dev>
In-Reply-To: <147378.rc759561532@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev> <147378.rc759561532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r901679156
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlpath/default.nix b/pkgs/development/python-modules/yamlpath/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchPypi
> +, isPy3k
> +, ruamel-yaml
> +}:
> +let
> +  pinned-ruamel-yaml = ruamel-yaml.overridePythonAttrs (

Thanks for the review, I moved the package out of python-modules.
