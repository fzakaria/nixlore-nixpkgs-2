From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 17:42:38 +0000
Message-ID: <141037.rc725673184@nixpkgs.nixlore.dev>
In-Reply-To: <141037.rc725666160@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev> <141037.rc725666160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#discussion_r725673184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
> @@ -9,12 +9,12 @@
>  
>  buildPythonPackage rec {
>    pname = "traits";
> -  version = "6.2.0";
> +  version = "6.3.0";
>    disabled = isPy27; # setup.py no longer py3 compat

Clearly a typo. Fix it if you like.
