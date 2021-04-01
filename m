From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx_rtd_theme: 0.4.3 -> 0.5.1
Date: Thu, 01 Apr 2021 07:45:36 +0000
Message-ID: <118180.rc605444066@nixpkgs.nixlore.dev>
In-Reply-To: <118180.patch.784242967724@nixpkgs.nixlore.dev>
References: <118180@nixpkgs.nixlore.dev> <118180.patch.784242967724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118180#discussion_r605444066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx_rtd_theme/default.nix b/pkgs/development/python-modules/sphinx_rtd_theme/default.nix
> @@ -8,25 +8,26 @@
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "ReadTheDocs.org theme for Sphinx";
> -    homepage = "https://github.com/snide/sphinx_rtd_theme/";
> -    license = licenses.bsd3;
> +    homepage = "https://github.com/readthedocs/sphinx_rtd_theme";
> +    license = licenses.mit;

The package is missing a maintainer.
