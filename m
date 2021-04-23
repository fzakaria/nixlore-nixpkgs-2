From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallgen: init at unstable-2021-02-21
Date: Fri, 23 Apr 2021 14:46:03 +0000
Message-ID: <120340.rc619278791@nixpkgs.nixlore.dev>
In-Reply-To: <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
References: <120340@nixpkgs.nixlore.dev> <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120340#discussion_r619278791
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallgen/default.nix b/pkgs/applications/misc/wallgen/default.nix
> @@ -0,0 +1,34 @@
> +with import <nixpkgs> { };
> +with pkgs.python3Packages;
> +
> +buildPythonApplication rec {
> +
> +  pname = "wallgen";
> +  version = "cf9cfbd";

See https://nixos.org/manual/nixpkgs/stable/#sec-package-naming: 
`If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".`
