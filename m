From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 16:56:40 +0000
Message-ID: <141037.rc725667628@nixpkgs.nixlore.dev>
In-Reply-To: <141037@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#discussion_r725667628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -12,13 +12,13 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "0.54.0";
> +  version = "0.54.1";
>    pname = "numba";
>    disabled = pythonOlder "3.6" || pythonAtLeast "3.10";

is the atLeast still true?
