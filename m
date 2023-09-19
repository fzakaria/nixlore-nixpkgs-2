From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Tue, 19 Sep 2023 14:13:35 +0000
Message-ID: <256126.rc1330204178@nixpkgs.nixlore.dev>
In-Reply-To: <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev> <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#discussion_r1330204178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -1,34 +1,60 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "openmvg";
>      repo = "openmvg";
> -    rev = "e1bbfe801986cd7171f36443a1573b0f69f3702d";
> -    sha256 = "sha256-DngfmejNFw5pogTo7Ec5aUey2LUQIojvJybLmtCfvVY=";
> +    rev = "d67601b7a70b28f95d444893fe6420fd4cce232e";
> +    sha256 = "sha256-jyrrj1d07U2LyA+NDN+SJ0eM+qIRsqKvHi+EF69m2Es=";
>      fetchSubmodules = true;

Since we are no longer using vendored dependencies, we don't need the submodules right?
