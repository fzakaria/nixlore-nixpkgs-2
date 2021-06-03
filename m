From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 3.5.0 -> 3.7.0
Date: Thu, 03 Jun 2021 06:08:59 +0000
Message-ID: <124244.rc644510259@nixpkgs.nixlore.dev>
In-Reply-To: <124244.rc643166004@nixpkgs.nixlore.dev>
References: <124244@nixpkgs.nixlore.dev> <124244.rc643166004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124244#discussion_r644510259
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -3,25 +3,26 @@
> [...]
>  
>    patches = [
> -    # fixes examples not compiling in 3.5.0
> +    # fixes incorrect version being set by cmake
>      (fetchpatch {
> -      url = "https://patch-diff.githubusercontent.com/raw/raysan5/raylib/pull/1470.patch";
> -      sha256 = "1ff5l839wl8dxwrs2bwky7kqa8kk9qmsflg31sk5vbil68dzbzg0";
> +      url = "https://patch-diff.githubusercontent.com/raw/raysan5/raylib/pull/1761.patch";

The contents of these two files are 1:1
https://patch-diff.githubusercontent.com/raw/raysan5/raylib/pull/1761.patch
https://github.com/raysan5/raylib/commit/204aa4c46fdd6986aa0130eeba658562c540759f.patch

I'm curious what this change does?
