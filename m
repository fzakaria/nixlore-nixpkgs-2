From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Mon, 19 Oct 2020 01:54:45 +0000
Message-ID: <101045.rc507341940@nixpkgs.nixlore.dev>
In-Reply-To: <101045.rc507326096@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.rc507326096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r507341940
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -6,24 +6,16 @@
>  
>  buildPythonPackage rec {
>    pname = "pyxdg";
> -  version = "0.26";
> +  version = "0.27";
>  
>    src = fetchPypi {

Of note, this fixes one test error
