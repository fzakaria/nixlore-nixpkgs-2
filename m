From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add fixes for API v4/R55+
Date: Sun, 17 Oct 2021 17:46:16 +0000
Message-ID: <141961.rc730451492@nixpkgs.nixlore.dev>
In-Reply-To: <141961.rc730442776@nixpkgs.nixlore.dev>
References: <141961@nixpkgs.nixlore.dev> <141961.rc730442776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141961#discussion_r730451492
X-GitHub-Login: rnhmjoj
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

Ok, thank you for the confirmation.
