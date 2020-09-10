From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: enable videoio on darwin
Date: Thu, 10 Sep 2020 12:41:42 +0000
Message-ID: <97633.rc486303778@nixpkgs.nixlore.dev>
In-Reply-To: <97633.patch.1966a0a4e1c1@nixpkgs.nixlore.dev>
References: <97633@nixpkgs.nixlore.dev> <97633.patch.1966a0a4e1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97633#discussion_r486303778
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -255,7 +255,7 @@ stdenv.mkDerivation {
>    ] ++ lib.optionals stdenv.isDarwin [
>      "-DWITH_OPENCL=OFF"
>      "-DWITH_LAPACK=OFF"
> -    "-DBUILD_opencv_videoio=OFF"
> +    "-DBUILD_opencv_videoio=ON"

I think this may be enabled by default, so we don't have to explicitly set the option
