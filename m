From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friture: unstable-2020-02-16 -> 0.47
Date: Sun, 15 Aug 2021 02:22:48 +0000
Message-ID: <133781.rc689017767@nixpkgs.nixlore.dev>
In-Reply-To: <133781.rc689011407@nixpkgs.nixlore.dev>
References: <133781@nixpkgs.nixlore.dev> <133781.rc689011407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133781#discussion_r689017767
X-GitHub-Login: cyclic-pentane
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

Neat, I wasn't aware of this
