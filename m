From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 7.0.0 -> 8.0.0
Date: Sat, 07 May 2022 17:08:16 +0000
Message-ID: <171874.rc867373650@nixpkgs.nixlore.dev>
In-Reply-To: <171874.patch.3bf217495b16@nixpkgs.nixlore.dev>
References: <171874@nixpkgs.nixlore.dev> <171874.patch.3bf217495b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171874#discussion_r867373650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/db-dtypes/default.nix b/pkgs/development/python-modules/db-dtypes/default.nix
> @@ -12,11 +13,20 @@ buildPythonPackage rec {
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "3070d1a8d86ff0b5d9b16f15c5fab9c18893c6b3d5723cd95ee397b169049454";
> +  src = fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = "python-db-dtypes-pandas";
> +    rev = "v${version}";
> +    sha256 = "sha256-7u/E0ICiz7LQfuplm/mkGlWrgGEPqeMwM3CUhfH6868=";

if I am correct this can be `hash = ...`
