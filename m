From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: add patch for octave incorrectly failing on package builds
Date: Fri, 13 May 2022 17:48:16 +0000
Message-ID: <172886.rc872639370@nixpkgs.nixlore.dev>
In-Reply-To: <172886.rc872563491@nixpkgs.nixlore.dev>
References: <172886@nixpkgs.nixlore.dev> <172886.rc872563491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172886#discussion_r872639370
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -119,6 +119,10 @@ let
>        sha256 = "sha256-1KnYHz9ntKbgfLeoDcsQrV6RdvzDB2LHCoFYCmS4sLY=";
>      };
>  
> +    patches = [
> +      ./patches/bug62436.patch

Oh I'm sorry @KarlJoad :grin: but I meant to comment this link:

https://savannah.gnu.org/bugs/?func=detailitem&item_id=62436
