From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pep8-naming: fix tests
Date: Wed, 07 Jul 2021 01:03:24 +0000
Message-ID: <129486.rc664967723@nixpkgs.nixlore.dev>
In-Reply-To: <129486.patch.d8dc2f15ea4f@nixpkgs.nixlore.dev>
References: <129486@nixpkgs.nixlore.dev> <129486.patch.d8dc2f15ea4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129486#discussion_r664967723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep8-naming/default.nix b/pkgs/development/python-modules/pep8-naming/default.nix
> @@ -12,10 +16,27 @@ buildPythonPackage rec {
>      sha256 = "0937rnk3c2z1jkdmbw9hfm80p5k467q7rqhn6slfiprs4kflgpd1";
>    };
>  
> +  patches = [

doesn't apply for me.
```
       > applying patch /nix/store/gc9hjsi1ibrb0qgikwpa2bp670bfrnq6-6d62db81d7967e123e29673a4796fefec6f06d26.patch
       > patching file run_tests.py
       > Hunk #1 FAILED at 89.
       > 1 out of 1 hunk FAILED -- saving rejects to file run_tests.py.rej
       For full logs, run 'nix log /nix/store/spb52ia2a7spra1fvddz8wdy483ydlgy-python3.7-pep8-naming-0.4.1.drv'
```
