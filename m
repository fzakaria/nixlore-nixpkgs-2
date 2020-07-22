From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: init at 3.1.1
Date: Wed, 22 Jul 2020 10:30:09 +0000
Message-ID: <93613.rc458694948@nixpkgs.nixlore.dev>
In-Reply-To: <93613.r453190958@nixpkgs.nixlore.dev>
References: <93613@nixpkgs.nixlore.dev> <93613.r453190958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93613#discussion_r458694948
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openhantek6022/cmake-paths.patch b/pkgs/applications/science/electronics/openhantek6022/cmake-paths.patch
> @@ -0,0 +1,51 @@
> [...]
> +index 192823e..c66aa7b 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -59,36 +59,36 @@ if (WIN32)
> + endif()
> + 
> + if("${CMAKE_SYSTEM}" MATCHES "Linux")
> +-  if(EXISTS "/lib/udev/rules.d/")

My other comment about `substituteInPlace` probably also applies here. (And/or use `sed`.)
