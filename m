From: "grafikrobot" <grafikrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Fri, 26 Feb 2021 22:20:28 +0000
Message-ID: <114411.rc583954378@nixpkgs.nixlore.dev>
In-Reply-To: <114411.rc583448154@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev> <114411.rc583448154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#discussion_r583954378
X-GitHub-Login: grafikrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/cross-compile-175.patch b/pkgs/development/libraries/boost/cross-compile-175.patch
> @@ -0,0 +1,7 @@
> +--- a/bootstrap.sh
> ++++ b/bootstrap.sh
> +@@ -225,4 +225,4 @@
> +   pwd=`pwd`
> +-  (cd "$my_dir/tools/build/src/engine" && ./build.sh)
> ++  (cd "$my_dir/tools/build/src/engine" && BUILD_CXX="$CXX_FOR_BUILD" ./build.sh cross-cxx)

What?
