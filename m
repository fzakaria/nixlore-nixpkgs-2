From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-suppression-for-voice: init at 2020-10-12
Date: Mon, 19 Oct 2020 06:44:15 +0000
Message-ID: <100688.rc507507781@nixpkgs.nixlore.dev>
In-Reply-To: <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
References: <100688@nixpkgs.nixlore.dev> <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100688#discussion_r507507781
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/noise-suppression-for-voice/default.nix b/pkgs/development/libraries/noise-suppression-for-voice/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "noise-supression-for-voice";
> +  version = "2020-10-12";

According to: https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions :

>  If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 

So `pname` should have `-unstable` at the end.
