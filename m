From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-bin, zulu8, zulu, graalvm8-ce, graalvm11-ce: remove demo, sample, and broken man pages
Date: Tue, 04 May 2021 06:19:13 +0000
Message-ID: <121657.rc625531899@nixpkgs.nixlore.dev>
In-Reply-To: <121657.rc625531245@nixpkgs.nixlore.dev>
References: <121657@nixpkgs.nixlore.dev> <121657.rc625531245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121657#discussion_r625531899
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/8.nix b/pkgs/development/compilers/zulu/8.nix
> @@ -91,6 +97,10 @@ in stdenv.mkDerivation {
>        patchelf --add-needed libfontconfig.so {} \;
>    '';
>  
> +  postFixup = stdenv.lib.optional stdenv.isDarwin ''

Thank you! Fixed.
