From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: add patch: false alarm for non overlapping sections
Date: Tue, 08 Dec 2020 18:40:39 +0000
Message-ID: <106340.rc538709937@nixpkgs.nixlore.dev>
In-Reply-To: <106340.patch.f9d5e1c8278c@nixpkgs.nixlore.dev>
References: <106340@nixpkgs.nixlore.dev> <106340.patch.f9d5e1c8278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106340#discussion_r538709937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>      sha256 = "14npmdxppmh0ci140w8i8cy7zg1pnqg81a1mdsnza711ab7k36k9";
>    };
>  
> +  patches = [
> +    ./PR230-fix-false-alarm-for-non-overlapping-sections.patch

Can you use fetchpatch from the PR?
