From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Sat, 31 Jul 2021 19:42:56 +0000
Message-ID: <132215.rc680401248@nixpkgs.nixlore.dev>
In-Reply-To: <132215.r719598795@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.r719598795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680401248
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/patch.patch b/pkgs/applications/blockchains/chia-plotter/patch.patch
> @@ -0,0 +1,50 @@
> [...]
> +index 970ec74..948441a 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -38,6 +38,7 @@ include_directories(
> + 	${BLAKE3_PATH}
> + 	${CMAKE_BINARY_DIR}/_deps/relic-src/include
> + 	${CMAKE_BINARY_DIR}/_deps/relic-build/include
> ++    @relic_src@/include

```suggestion
+     @relic_src@/include
```
