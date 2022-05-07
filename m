From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 16:40:05 +0000
Message-ID: <171959.rc867371145@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867371145
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -45,6 +48,7 @@
>    # see https://github.com/boostorg/process/issues/55
>  , enableS3 ? (!stdenv.isDarwin) || (lib.versionOlder boost.version "1.69" || lib.versionAtLeast boost.version "1.70")
>  , enableGcs ? !stdenv.isDarwin # google-cloud-cpp is not supported on darwin
> +, enableCuda ? false

`cudaSupport` is more commonly used
