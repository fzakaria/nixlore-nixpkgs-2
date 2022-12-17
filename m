From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dcmkt build
Date: Sat, 17 Dec 2022 10:04:14 +0000
Message-ID: <206265.rc1051378529@nixpkgs.nixlore.dev>
In-Reply-To: <206265.rc1049824636@nixpkgs.nixlore.dev>
References: <206265@nixpkgs.nixlore.dev> <206265.rc1049824636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206265#discussion_r1051378529
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/0001-Fix-cmake.patch b/pkgs/applications/science/medicine/dcmtk/0001-Fix-cmake.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 13c79c0..f27acaa 100644
> +--- a/CMake/dcmtk.pc.in
> ++++ b/CMake/dcmtk.pc.in
> +@@ -1,6 +1,6 @@
> +  prefix="@CMAKE_INSTALL_PREFIX@"
> +  exec_prefix="${prefix}"
> +- libdir="${prefix}/@CMAKE_INSTALL_LIBDIR@"
> ++ libdir="@CMAKE_INSTALL_LIBDIR@"

Done https://github.com/DCMTK/dcmtk/pull/75
