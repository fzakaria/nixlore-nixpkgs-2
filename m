From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quintom-cursor-theme: init at 2019-10-24
Date: Mon, 31 May 2021 10:45:46 +0000
Message-ID: <124360.rc642397035@nixpkgs.nixlore.dev>
In-Reply-To: <124360.rc642104972@nixpkgs.nixlore.dev>
References: <124360@nixpkgs.nixlore.dev> <124360.rc642104972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124360#discussion_r642397035
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/quintom-cursor-theme/default.nix b/pkgs/data/icons/quintom-cursor-theme/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenvNoCC, fetchFromGitLab, lib }:
> +stdenvNoCC.mkDerivation {
> +  pname = "quintom-cursor-theme";
> +  version = "2019-10-24";

From the [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming):
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
