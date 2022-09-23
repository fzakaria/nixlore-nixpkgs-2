From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 13:16:50 +0000
Message-ID: <191532.rc978647853@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc978592181@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc978592181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978647853
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrdfa3/default.nix b/pkgs/development/python-modules/pyrdfa3/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, fetchpatch
> +, isPy27
> +, rdflib
> +, html5lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyRdfa3";

Oops, I'd missed that one.
