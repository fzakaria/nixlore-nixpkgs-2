From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add fixes for API v4/R55+
Date: Sun, 17 Oct 2021 16:48:48 +0000
Message-ID: <141961.rc730444117@nixpkgs.nixlore.dev>
In-Reply-To: <141961.rc730442776@nixpkgs.nixlore.dev>
References: <141961@nixpkgs.nixlore.dev> <141961.rc730442776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141961#discussion_r730444117
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/editor.nix b/pkgs/development/libraries/vapoursynth/editor.nix
> @@ -1,18 +1,18 @@
> [...]
>    unwrapped = mkDerivation rec {
>      pname = "vapoursynth-editor";
> -    version = "R19";
> +    version = "R19-mod-4";
>  
> -    src = fetchFromBitbucket {
> -      owner = "mystery_keeper";
> +    src = fetchFromGitHub {

The original (https://bitbucket.org/mystery_keeper/vapoursynth-editor) seems unmaintained as the last commit was in 2019 and it lacks support for VapourSynth R55 and newer. The fork supports VapourSynth R55+, which is the reason I switched to it.
