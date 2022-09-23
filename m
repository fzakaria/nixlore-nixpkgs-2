From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 12:38:29 +0000
Message-ID: <191532.rc978592181@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.8c3ae3902d6c@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.8c3ae3902d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978592181
X-GitHub-Login: mweinelt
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

Package names should be normalized according to PEP503, which in this case means applying lower case.

```suggestion
  pname = "pyrdfa3";
```
