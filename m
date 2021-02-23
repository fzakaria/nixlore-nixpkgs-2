From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Tue, 23 Feb 2021 08:46:26 +0000
Message-ID: <114031.rc580855839@nixpkgs.nixlore.dev>
In-Reply-To: <114031.patch.9815ef3639ac@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev> <114031.patch.9815ef3639ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#discussion_r580855839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/data.nix b/pkgs/games/0ad/data.nix
> @@ -6,11 +6,13 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "0nnpzn0l2sw7z9bwgg6vacip6blahxsk6m90znvl7hb3mak5b6lj";
>    };
>  
> +  sourceRoot = ".";
> +
>    installPhase = ''
> -    rm binaries/data/tools/fontbuilder/fonts/*.txt
> +    rm -f binaries/data/tools/fontbuilder/fonts/*.txt

Please remove the -f or the line if it no longer applies.
