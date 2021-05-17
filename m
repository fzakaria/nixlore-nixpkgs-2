From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aplpy: fix with latest matplotlib
Date: Mon, 17 May 2021 21:42:58 +0000
Message-ID: <123379.rc633887837@nixpkgs.nixlore.dev>
In-Reply-To: <123379.rc633787507@nixpkgs.nixlore.dev>
References: <123379@nixpkgs.nixlore.dev> <123379.rc633787507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123379#discussion_r633887837
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
> @@ -27,13 +27,24 @@ buildPythonPackage rec {
>      sha256 = "239f3d83635ca4251536aeb577df7c60df77fc4d658097b92094719739aec3f3";
>    };
>  
> -  patches = [ (fetchpatch {
> +  patches = [
> +    (fetchpatch {
>        # Can be removed in next release after 2.0.3

The patch is still necessary. It's from https://github.com/NixOS/nixpkgs/pull/107770. I apologize for the confusing comment, I'll update it.
