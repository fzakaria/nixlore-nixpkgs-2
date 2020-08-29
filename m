From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-mux-ctrl: init at 2020-02-17
Date: Sat, 29 Aug 2020 00:22:24 +0000
Message-ID: <94416.rc479582584@nixpkgs.nixlore.dev>
In-Reply-To: <94416.patch.ba57562afe77@nixpkgs.nixlore.dev>
References: <94416@nixpkgs.nixlore.dev> <94416.patch.ba57562afe77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94416#discussion_r479582584
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, cmake, pkgconfig, libftdi1, popt}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sd-mux-ctrl";

From the manual, [18.2. Package naming](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming)

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

The `pname` should thus be `"sd-mux-ctrl-unstable"`.
