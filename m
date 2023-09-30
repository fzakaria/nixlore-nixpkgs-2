From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.11 -> 2.2.13
Date: Sat, 30 Sep 2023 11:57:02 +0000
Message-ID: <254964.rc1341951030@nixpkgs.nixlore.dev>
In-Reply-To: <254964.rc1341950187@nixpkgs.nixlore.dev>
References: <254964@nixpkgs.nixlore.dev> <254964.rc1341950187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254964#discussion_r1341951030
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -77,8 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> -    # Fix unknown command "CPMAddPackage" by not using Ccache.cmake
> +    # Make the build work without internet connectivity
> +    # See: https://build.opensuse.org/request/show/1109889
>      ./cmake.patch

The openSUSE patches use `CMakeLists.txt.orig` etc. so I had to manually create these patches for Nix
