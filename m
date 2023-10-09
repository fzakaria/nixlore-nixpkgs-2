From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 09 Oct 2023 19:00:47 +0000
Message-ID: <186462.rc1350704526@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1350704526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ucscGenomeBrowser";
> +      repo = pname;
> +      rev = "v${version}_base";
> +      sha256 = "1455dwzpaq4hyhcqj3fpwgq5a39kp46qarfbr6ms6l2lz583r083";
> +    };
> +    patches = [
> +      ./kent-utils.patch

Could you add a comment to this patch? Is this a manual backport of a patch that was merged upstream?
