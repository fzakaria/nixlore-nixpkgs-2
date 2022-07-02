From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourou: init at 0.7.2
Date: Sat, 02 Jul 2022 19:38:22 +0000
Message-ID: <179678.rc912394047@nixpkgs.nixlore.dev>
In-Reply-To: <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev> <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678#discussion_r912394047
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gourou/base64.patch b/pkgs/development/libraries/gourou/base64.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 0bfbbabff45e..427f3d275bdd 100644
> +--- a/src/bytearray.cpp
> ++++ b/src/bytearray.cpp
> +@@ -18,7 +18,7 @@
> + */
> + #include <string.h>
> +
> +-#include <base64/Base64.h>

Couldn't you just copy the `base64` file in `$sourceRoot/include/base64/Base64.h` instead?

If this works, this would allow us to drop a patch.
