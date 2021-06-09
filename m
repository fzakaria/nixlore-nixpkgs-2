From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligjpeg-turbo: v7 and 8 abi compatibility
Date: Wed, 09 Jun 2021 17:15:54 +0000
Message-ID: <126383.rc648513616@nixpkgs.nixlore.dev>
In-Reply-To: <126383.rc648509373@nixpkgs.nixlore.dev>
References: <126383@nixpkgs.nixlore.dev> <126383.rc648509373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126383#discussion_r648513616
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -1,6 +1,12 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, nasm
>  , openjdk
>  , enableJava ? false # whether to build the java wrapper
> +, enableJpeg7 ? false # whether to build libjpeg.so.7
> +, enableJpeg8 ? false # whether to build libjpeg.so.8

Thanks, I'm gonna check
