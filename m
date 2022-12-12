From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Mon, 12 Dec 2022 12:57:04 +0000
Message-ID: <205478.rc1045797238@nixpkgs.nixlore.dev>
In-Reply-To: <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1045797238
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, stdenv
> +, xorg
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "russ";
> +  version = "2022-11-19-unstable";

Apologies - one other thing I missed before is that `unstable`  should come before the date: "If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format." (https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming)
