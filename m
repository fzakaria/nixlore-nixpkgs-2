From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itk4, vtk_7: remove
Date: Sun, 04 Sep 2022 17:36:36 +0000
Message-ID: <189329.rc962346538@nixpkgs.nixlore.dev>
In-Reply-To: <189329.rc962345039@nixpkgs.nixlore.dev>
References: <189329@nixpkgs.nixlore.dev> <189329.rc962345039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189329#discussion_r962346538
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -22,8 +24,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "InsightSoftwareConsortium";
>      repo = "ITK";
> -    rev = "v${version}";
> -    sha256 = "sha256-KaVe9FMGm4ZVMpwAT12fA67T0qZS3ZueiI8z85+xSwE=";
> +    rev = rev;

Changed, thanks.
