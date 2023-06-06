From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] python3Packages.mypy: 1.0.1 -> 1.3.0
Date: Tue, 06 Jun 2023 12:05:31 +0000
Message-ID: <236265.rc1219516684@nixpkgs.nixlore.dev>
In-Reply-To: <236265.patch.f357d8d5054a@nixpkgs.nixlore.dev>
References: <236265@nixpkgs.nixlore.dev> <236265.patch.f357d8d5054a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236265#discussion_r1219516684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -41,24 +41,9 @@ buildPythonPackage rec {
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-vxPEUDC6fkYYiOl5nHf0qwMgPDC+9Vw56eTUQ174raQ=";
> +    hash = "sha256-dfKuIyzgZo5hAZHighpXH78dHJ1PMbyCakyxF34CnMQ=";
>    };
>  
> -  patches = [
> -    # Fix compatibility with setupptools>=67.4.0
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
