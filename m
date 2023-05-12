From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyside6: cleanup, fix build on darwin
Date: Fri, 12 May 2023 05:41:25 +0000
Message-ID: <231325.rc1191927388@nixpkgs.nixlore.dev>
In-Reply-To: <231325.rc1191804325@nixpkgs.nixlore.dev>
References: <231325@nixpkgs.nixlore.dev> <231325.rc1191804325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231325#discussion_r1191927388
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -27,6 +28,8 @@ stdenv.mkDerivation rec {
>      cmake
>      ninja
>      python
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    moveBuildTree
>    ];
>  
>    buildInputs = with qt6; [

Done.
