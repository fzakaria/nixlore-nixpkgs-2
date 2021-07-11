From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Sun, 11 Jul 2021 22:32:51 +0000
Message-ID: <121373.rc667544482@nixpkgs.nixlore.dev>
In-Reply-To: <121373.rc666061558@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.rc666061558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r667544482
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -16,18 +16,18 @@ let
> [...]
> +  version = "unstable-2021-05-01";
>  
>    src = fetchFromGitHub {
>      owner = "GoldenCheetah";
>      repo = "GoldenCheetah";
> -    rev = "V${version}";
> -    sha256 = "1lyd0b2s3s9c2ppj7l4hf3s4gfzscaaam2pbiaby714bi9nr0ka7";
> +    rev = "v3.5-DEV1804-1240-gc9e01353a";

This has been updated to `3.6-DEV2107`, which is an official tag. I forgot to push parts of this, but did this now.
