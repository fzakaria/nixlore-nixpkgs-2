From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.superqt: 0.3.3 -> 0.3.5
Date: Fri, 19 Aug 2022 09:53:39 +0000
Message-ID: <187268.rc950021147@nixpkgs.nixlore.dev>
In-Reply-To: <187268.patch.c813975ef519@nixpkgs.nixlore.dev>
References: <187268@nixpkgs.nixlore.dev> <187268.patch.c813975ef519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187268#discussion_r950021147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
> @@ -7,23 +7,34 @@
> [...]
>  , pytestCheckHook
> +, pygments
>  }:
>  
>  buildPythonPackage rec {
>    pname = "superqt";
> -  version = "0.3.3";
> +  version = "0.3.5";

```suggestion
  format = "pyproject";

```
