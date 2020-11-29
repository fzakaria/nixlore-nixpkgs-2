From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc68: init at unstable-2020-05-18
Date: Sun, 29 Nov 2020 21:19:53 +0000
Message-ID: <98006.rc532267858@nixpkgs.nixlore.dev>
In-Reply-To: <98006.rc531749606@nixpkgs.nixlore.dev>
References: <98006@nixpkgs.nixlore.dev> <98006.rc531749606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98006#discussion_r532267858
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sc68/default.nix b/pkgs/applications/audio/sc68/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname   = "sc68";
> +  version = "unstable-2020-05-18";
> +
> +  src = fetchsvn {
> +    url = "svn://svn.code.sf.net/p/sc68/code/";
> +    rev = "693";

That doesn't sit well with me. It's a revision number, so closer to a commit than a release.

> If a package is not a release but a commit from a repository, then the version part of the name *must* be the date of that (fetched) commit.
