From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friture: unstable-2020-02-16 -> 0.47
Date: Sun, 15 Aug 2021 01:04:13 +0000
Message-ID: <133781.rc689011407@nixpkgs.nixlore.dev>
In-Reply-To: <133781.patch.82fc15e6ae1e@nixpkgs.nixlore.dev>
References: <133781@nixpkgs.nixlore.dev> <133781.patch.82fc15e6ae1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133781#discussion_r689011407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -1,16 +1,16 @@
> -{ lib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
> +{ lib, fetchFromGitHub, python39Packages, wrapQtAppsHook }:
>  
>  let
> -  py = python3Packages;
> +  py = python39Packages;

Please revert this. python3 points to python39.
