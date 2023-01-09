From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teyjus: 2.1 -> unstable-2019-07-26
Date: Mon, 09 Jan 2023 18:52:56 +0000
Message-ID: <209920.rc1064998660@nixpkgs.nixlore.dev>
In-Reply-To: <209920.patch.3e15a7a463a3@nixpkgs.nixlore.dev>
References: <209920@nixpkgs.nixlore.dev> <209920.patch.3e15a7a463a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209920#discussion_r1064998660
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
> @@ -11,7 +11,31 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-DlEzwmcsJTwH+VAa1G4VqSAugQKPFVlBzYOi19Y56SM=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/gentoo/gentoo/raw/6c807fa38179efb2bfe09acf1a332c7bdf7fe0c0/dev-lang/teyjus/files/teyjus-2.1-p004-Renaming-ccode_stubs-for-compilation.patch";
> +      sha256 = "sha256-CC3LHhLCyys91gMJd3c99fg/4lDubEpvR/2oiIJwGXk=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/gentoo/gentoo/raw/6c807fa38179efb2bfe09acf1a332c7bdf7fe0c0/dev-lang/teyjus/files/teyjus-2.1-p005-Unbundle-ocaml-header-files.patch";

Although I guess this patch still needs to be fetched from Gentoo
