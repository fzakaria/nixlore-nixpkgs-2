From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: 120 -> unstable-2020-12-27
Date: Mon, 18 Jan 2021 13:05:48 +0000
Message-ID: <98011.rc559553574@nixpkgs.nixlore.dev>
In-Reply-To: <98011.rc559546248@nixpkgs.nixlore.dev>
References: <98011@nixpkgs.nixlore.dev> <98011.rc559546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98011#discussion_r559553574
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/acme/default.nix b/pkgs/development/compilers/acme/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "acme";
> -  version = "120";
> +  version = "unstable-2020-08-26";

That's the *SVN revision number* of this commit, not a *release version*.

> If a package is **not a release but a commit** from a repository, then the version part of the name must be the date of that (fetched) commit.

The software had actual numbered releases so that'd be double-incorrect.
