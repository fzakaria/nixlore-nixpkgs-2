From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q1.2 -> 2020.Q1.3
Date: Tue, 09 Feb 2021 22:00:56 +0000
Message-ID: <112528.rc573276008@nixpkgs.nixlore.dev>
In-Reply-To: <112528.patch.476f38b7f3bf@nixpkgs.nixlore.dev>
References: <112528@nixpkgs.nixlore.dev> <112528.patch.476f38b7f3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112528#discussion_r573276008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -21,13 +21,13 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "amdvlk";
> -  version = "2021.Q1.2";
> +  version = "2021.Q1.3";
>  
>    src = fetchRepoProject {

This could be switched to fetchFromGitHub.
