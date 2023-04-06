From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Thu, 06 Apr 2023 07:57:05 +0000
Message-ID: <222633.rc1159420276@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156561198@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156561198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1159420276
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +, git
> +, glew
> +, SDL2
> +, zlib
> +, minizip
> +, libjpeg
> +, curl
> +, lua5_4

the committed version doesn't specify lua so we have.
```
> CMake Error at /nix/store/ir1ws5v6q9b4qpky3y48y9a9lmzg5q0c-cmake-3.25.2/share/cmake-3.25/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find Lua: Found unsuitable version "5.2.4", but required is at
       >   least "5.4" (found
```       
also it used the common callPackage so maybe you forgot to push these changes. Once fixed, I'll merge.
