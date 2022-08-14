From: "neverupdate" <neverupdate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Sun, 14 Aug 2022 23:05:30 +0000
Message-ID: <186382.rc945354243@nixpkgs.nixlore.dev>
In-Reply-To: <186382.rc945279310@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev> <186382.rc945279310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#discussion_r945354243
X-GitHub-Login: neverupdate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/feather-wallet/config_fix.patch b/pkgs/applications/blockchains/feather-wallet/config_fix.patch
> @@ -0,0 +1,12 @@
> [...]
> +index ce8c9fb..93b85a4 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -152,6 +152,7 @@ if(TOR_DIR)
> +     message(STATUS "Embedding Tor binaries at ${TOR_DIR}")
> + else()
> +     message(STATUS "Skipping Tor inclusion because -DTOR_DIR=Off")
> ++    configure_file("cmake/config-feather.h.cmake" "${CMAKE_CURRENT_SOURCE_DIR}/src/config-feather.h")

Yes, someone already reported it here: https://github.com/feather-wallet/feather/issues/33
