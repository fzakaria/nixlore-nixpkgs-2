From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Wed, 27 Oct 2021 19:33:22 +0000
Message-ID: <137707.rc737783910@nixpkgs.nixlore.dev>
In-Reply-To: <137707.patch.ae883b464e7c@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.patch.ae883b464e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r737783910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -40,117 +27,12 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -  ARROW_MIMALLOC_URL = fetchurl {
> +  arrow-mimalloc = fetchurl {
>      # From
>      # ./cpp/cmake_modules/ThirdpartyToolchain.cmake
>      # ./cpp/thirdparty/versions.txt
>      url =
>        "https://github.com/microsoft/mimalloc/archive/v1.7.2.tar.gz";

```suggestion
    url = "https://github.com/microsoft/mimalloc/archive/v1.7.2.tar.gz";
```
please substitute 1.7.2
