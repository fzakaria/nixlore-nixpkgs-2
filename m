From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pythran: 0.9.12 -> 0.11.0
Date: Tue, 28 Jun 2022 19:43:47 +0000
Message-ID: <179421.rc908877787@nixpkgs.nixlore.dev>
In-Reply-To: <179421.patch.261055164319@nixpkgs.nixlore.dev>
References: <179421@nixpkgs.nixlore.dev> <179421.patch.261055164319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179421#discussion_r908877787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
> @@ -62,14 +55,7 @@ in buildPythonPackage rec {
>      "pythran.spec"
>    ];
>  
> -  checkInputs = [
> -    pytestCheckHook
> -    numpy
> -    scipy

If we drop this, we should also drop them from the inputs if they are unused.
