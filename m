From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Fri, 05 Feb 2021 13:54:06 +0000
Message-ID: <111632.rc570982276@nixpkgs.nixlore.dev>
In-Reply-To: <111632.rc569426395@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.rc569426395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r570982276
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "iotools";
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "adurbin";
> +    repo = pname;
> +    rev = "18949fdc4dedb1da3f51ee83a582b112fb9f2c71";

> Can I also use the first chars of the git revision id?

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
> If a package is not a release but a commit from a repository, then the version part of the name **must** be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
