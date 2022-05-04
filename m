From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Samuela/jupyter stuff
Date: Wed, 04 May 2022 20:19:48 +0000
Message-ID: <171563.rc865317883@nixpkgs.nixlore.dev>
In-Reply-To: <171563.rc865283159@nixpkgs.nixlore.dev>
References: <171563@nixpkgs.nixlore.dev> <171563.rc865283159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865317883
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -41,46 +44,55 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [ pytestCheckHook glibcLocales ];
> -
>    propagatedBuildInputs = [
> -    entrypoints bleach mistune jinja2 pygments traitlets testpath
> -    jupyter_core nbformat ipykernel pandocfilters tornado jupyter-client
> -    defusedxml beautifulsoup4
>      (nbclient.override { doCheck = false; }) # avoid infinite recursion

This whole PR should be rebased/redone after https://github.com/NixOS/nixpkgs/pull/171572 and https://github.com/NixOS/nixpkgs/pull/168473 land.
