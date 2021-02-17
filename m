From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shhgit: init at 0.4-7e55062
Date: Wed, 17 Feb 2021 05:00:40 +0000
Message-ID: <113284.rc577326896@nixpkgs.nixlore.dev>
In-Reply-To: <113284.rc577034321@nixpkgs.nixlore.dev>
References: <113284@nixpkgs.nixlore.dev> <113284.rc577034321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113284#discussion_r577326896
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/shhgit/default.nix b/pkgs/tools/security/shhgit/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "shhgit";

What do you mean by unclear?

Excerpt from https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
