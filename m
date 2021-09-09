From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 21:06:46 +0000
Message-ID: <137069.rc705698793@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc705179773@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc705179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705698793
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -104,27 +120,22 @@ let
> [...]
> -    bazel = bazel_3;
>  
>      src = fetchFromGitHub {
>        owner = "tensorflow";
>        repo = "tensorflow";
>        rev = "v${version}";
> -      sha256 = "07a2y05hixch1bjag5pzw3p1m7bdj3bq4gdvmsfk2xraz49b1pi8";
> +      sha256 = "sha256:0736mx2b9q8fzyl523h1qlqmjqbngx36c9fmddzavw09az49bhh7";

Done in https://github.com/NixOS/nixpkgs/pull/137069/commits/fbb90e026bd0b7d05bdc5d02ff96ec1795bba297.
