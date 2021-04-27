From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Tue, 27 Apr 2021 21:28:01 +0000
Message-ID: <120937.rc621613567@nixpkgs.nixlore.dev>
In-Reply-To: <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev> <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#discussion_r621613567
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bottom-rs/default.nix b/pkgs/tools/misc/bottom-rs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bottom-rs";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bottom-software-foundation";
> +    repo = pname;
> +    rev = "3451cdadd7c4e64fe8e7f43e986a18628a741dec";

See https://nixos.org/manual/nixpkgs/stable/#sec-package-naming:
`If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".`
