From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Thu, 31 Dec 2020 08:01:26 +0000
Message-ID: <92708.rc550422939@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r550422939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/headers.patch b/pkgs/development/libraries/libtiff/headers.patch
> @@ -0,0 +1,13 @@
> [...]
> ++++ b/libtiff/CMakeLists.txt	2020-11-27 21:50:03.527831837 +0000
> +@@ -42,6 +42,9 @@
> +   libtiffxx.map)
> + 
> + set(tiff_HEADERS
> ++  tiffiop.h
> ++  ${CMAKE_CURRENT_BINARY_DIR}/tif_config.h
> ++  tif_dir.h

What are these headers used for?
