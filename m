From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draco: 1.5.0 -> 1.5.2
Date: Wed, 23 Mar 2022 01:24:30 +0000
Message-ID: <165346.rc832758072@nixpkgs.nixlore.dev>
In-Reply-To: <165346.patch.a8cff2064948@nixpkgs.nixlore.dev>
References: <165346@nixpkgs.nixlore.dev> <165346.patch.a8cff2064948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165346#discussion_r832758072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/draco/default.nix b/pkgs/development/libraries/draco/default.nix
> @@ -11,14 +12,14 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "draco";
>      rev = version;
> -    hash = "sha256-BoJg2lZBPVVm6Nc0XK8QSISpe+B8tpgRg9PFncN4+fY=";
> +    sha256 = "sha256-o6KQJFrnxx2kz6g3vXk1w435OmaJhAJjzsKM/gmVJ2M=";
>      fetchSubmodules = true;

Why not devendor stuff? https://github.com/google/draco/blob/master/BUILDING.md#transcoder
