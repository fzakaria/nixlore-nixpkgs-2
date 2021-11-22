From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: install the kde related themes
Date: Mon, 22 Nov 2021 13:33:23 +0000
Message-ID: <146997.rc754283066@nixpkgs.nixlore.dev>
In-Reply-To: <146997.rc754271341@nixpkgs.nixlore.dev>
References: <146997@nixpkgs.nixlore.dev> <146997.rc754271341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146997#discussion_r754283066
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "nordic";
> -  version = "unstable-2021-11-19";
> +  version = "2.1.0";

No. Because the revision currently used in the nix expression is the same that was tagged as v2.1.0 in the git repository, two days after the publication of the revision.

The author organizes the themes using git branches. The master branch corresponds to the base nordic theme. The theme variants are available at other branches. Therefore in order to keep offering all of them we still need to fetch the specific revisions in each branch.
