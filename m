From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:21:24 +0000
Message-ID: <235226.rc1259900675@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259900675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/fix-imported-targets.patch b/pkgs/development/libraries/catboost/fix-imported-targets.patch
> @@ -0,0 +1,520 @@
> [...]
> +--- a/library/cpp/neh/CMakeLists.darwin-arm64.txt
> ++++ b/library/cpp/neh/CMakeLists.darwin-arm64.txt
> +@@ -19,7 +19,7 @@ add_library(library-cpp-neh)
> + target_link_libraries(library-cpp-neh PUBLIC
> +   contrib-libs-cxxsupp
> +   yutil
> +-  OpenSSL::OpenSSL
> ++  OpenSSL::SSL

Same here, it would also reduce the amount of added lines
