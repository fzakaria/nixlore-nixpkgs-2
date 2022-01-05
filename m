From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Wed, 05 Jan 2022 01:21:27 +0000
Message-ID: <153432.rc778488575@nixpkgs.nixlore.dev>
In-Reply-To: <153432.patch.deb41aa90e79@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev> <153432.patch.deb41aa90e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#discussion_r778488575
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
> @@ -17,6 +18,14 @@ buildPythonPackage rec {
>      sha256 = "b2e5b40261e20f354d198eae92afc10d750afb487ed5e50f9c4eaf07c184146f";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Patches should also have a comment, what they fix and when we can remove them.
