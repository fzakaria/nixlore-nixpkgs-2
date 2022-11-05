From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdoc3: patch failing test
Date: Sat, 05 Nov 2022 21:01:51 +0000
Message-ID: <198626.rc1014726629@nixpkgs.nixlore.dev>
In-Reply-To: <198626.patch.5b42ce13ba8a@nixpkgs.nixlore.dev>
References: <198626@nixpkgs.nixlore.dev> <198626.patch.5b42ce13ba8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198626#discussion_r1014726629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
> @@ -17,15 +17,22 @@ buildPythonPackage rec {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "5f22e7bcb969006738e1aa4219c75a32f34c2d62d46dc9d2fb2d3e0b0287e4b7";
> +    hash = "sha256-XyLnvLlpAGc44apCGcdaMvNMLWLUbcnS+y0+CwKH5Lc=";

Updating hashes like this introduces noise which we can avoid.
