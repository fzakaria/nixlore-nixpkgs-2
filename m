From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: build as shared library
Date: Wed, 25 Jan 2023 09:49:02 +0000
Message-ID: <212446.rc1086416414@nixpkgs.nixlore.dev>
In-Reply-To: <212446.rc1086190379@nixpkgs.nixlore.dev>
References: <212446@nixpkgs.nixlore.dev> <212446.rc1086190379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212446#discussion_r1086416414
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_FLAGS=-std=c++11"
>      "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
>      "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
> +    "-DOpenMVG_BUILD_SHARED=ON"

Good one, fixed
