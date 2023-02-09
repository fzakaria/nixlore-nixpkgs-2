From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperview: init at unstable-2020-09-22
Date: Thu, 09 Feb 2023 20:49:25 +0000
Message-ID: <209624.rc1102008568@nixpkgs.nixlore.dev>
In-Reply-To: <209624.patch.0614908d6268@nixpkgs.nixlore.dev>
References: <209624@nixpkgs.nixlore.dev> <209624.patch.0614908d6268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209624#discussion_r1102008568
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/paperview/default.nix b/pkgs/tools/X11/paperview/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +, libX11
> +, SDL2
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "paperview";
> +  version = "40162fb76566fec8163c338c169c2fcd9df6ef42"; # project dont have any releases/tags

> If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format. 

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
