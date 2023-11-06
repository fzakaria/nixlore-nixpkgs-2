From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Mon, 06 Nov 2023 23:26:45 +0000
Message-ID: <259479.rc1384167208@nixpkgs.nixlore.dev>
In-Reply-To: <259479.rc1384163033@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev> <259479.rc1384163033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#discussion_r1384167208
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -18,25 +21,33 @@ stdenv.mkDerivation rec {
>      hash = "sha256-QCrym8g5J1qwsFpU/PB8zZIWdM3YzOySknISSbQE4Sc=";
>    };
>  
> -  makeFlags = [
> -    "PREFIX=$(out)"
> -    "LIBTOOL=${lib.getExe libtool}"
> +  patches = [
> +    # This test does not work on macos

I've forced push the description of the patch.
