From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-filter-subpackage: move pytestCheckHook to checkInputs
Date: Sat, 21 Aug 2021 06:45:55 +0000
Message-ID: <133497.rc693314748@nixpkgs.nixlore.dev>
In-Reply-To: <133497.rc693267233@nixpkgs.nixlore.dev>
References: <133497@nixpkgs.nixlore.dev> <133497.rc693267233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133497#discussion_r693314748
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
> @@ -67,6 +68,7 @@ buildPythonPackage rec {
>  
>    checkInputs = [
>      hypothesis
> +    pytest

fixed it!
