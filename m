From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Tue, 26 Jul 2022 08:14:29 +0000
Message-ID: <182909.rc929661670@nixpkgs.nixlore.dev>
In-Reply-To: <182909.rc929655587@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.rc929655587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r929661670
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-headers/fix-cmakelists-darwin.patch b/pkgs/development/libraries/opencl-headers/fix-cmakelists-darwin.patch
> @@ -0,0 +1,25 @@
> [...]
> ++++ b/CMakeLists.txt	2022-07-25 23:03:21.785394845 -0400
> +@@ -22,8 +22,8 @@
> + 
> + if(CMAKE_SYSTEM_NAME MATCHES Darwin)
> +   execute_process(
> +-    COMMAND ln -shf ${CMAKE_CURRENT_SOURCE_DIR}/CL ${CMAKE_CURRENT_BINARY_DIR}/CL
> +-    COMMAND ln -shf ${CMAKE_CURRENT_SOURCE_DIR}/CL ${CMAKE_CURRENT_BINARY_DIR}/OpenCL
> ++    COMMAND ln -snf ${CMAKE_CURRENT_SOURCE_DIR}/CL ${CMAKE_CURRENT_BINARY_DIR}/CL

I may send the patch in the next few days though, I do have it in mind.
