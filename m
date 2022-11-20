From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmymoney: switch from qtwebkit to qtwebengine
Date: Sun, 20 Nov 2022 19:48:34 +0000
Message-ID: <201953.rc1027342946@nixpkgs.nixlore.dev>
In-Reply-To: <201953.rc1027133024@nixpkgs.nixlore.dev>
References: <201953@nixpkgs.nixlore.dev> <201953.rc1027133024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201953#discussion_r1027342946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alkimia/default.nix b/pkgs/development/libraries/alkimia/default.nix
> @@ -14,7 +14,7 @@ mkDerivation rec {
>  
>    nativeBuildInputs = [ extra-cmake-modules doxygen graphviz ];
>  
> -  buildInputs = [ qtbase qtwebkit kdelibs4support plasma-framework knewstuff kpackage ];
> +  buildInputs = [ qtbase qtwebengine kdelibs4support plasma-framework knewstuff kpackage ];

> I've included the comment in the code now.

I don't see the comment..
