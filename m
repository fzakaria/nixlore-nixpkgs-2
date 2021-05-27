From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmsolver: init at 1.3.0
Date: Thu, 27 May 2021 01:53:26 +0000
Message-ID: <124519.rc640233825@nixpkgs.nixlore.dev>
In-Reply-To: <124519.patch.3f1fc1731e4a@nixpkgs.nixlore.dev>
References: <124519@nixpkgs.nixlore.dev> <124519.patch.3f1fc1731e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124519#discussion_r640233825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcmsolver/default.nix b/pkgs/development/libraries/pcmsolver/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, perl, gfortran, python
> +, boost, eigen, zlib
> +} :
> +
> +stdenv.mkDerivation rec {
> +  pname = "pcmsolver";
> +  version = "1.3.0";
> +

```suggestion

  src = fetchFromGitHub  {
    owner = "PCMSolver";
    repo = pname;
    rev = "v${version}";
    sha256= "0jrxr8z21hjy7ik999hna9rdqy221kbkl3qkb06xw7g80rc9x9yr";
  };

```
