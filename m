From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine{Unstable,Staging}: 6.7 -> 6.9
Date: Sat, 29 May 2021 16:09:26 +0000
Message-ID: <124691.rc641955545@nixpkgs.nixlore.dev>
In-Reply-To: <124691.rc641942328@nixpkgs.nixlore.dev>
References: <124691@nixpkgs.nixlore.dev> <124691.rc641942328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124691#discussion_r641955545
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -79,6 +79,13 @@ in stdenv.mkDerivation rec {
>    )'';
>  
>    patches = [
> +    # Fix for wine 6.8+ (remove patch in next release):
> +    (fetchpatch {

Oops, fixed.
