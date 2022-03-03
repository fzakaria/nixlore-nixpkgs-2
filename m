From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Thu, 03 Mar 2022 13:14:04 +0000
Message-ID: <157087.rc818642800@nixpkgs.nixlore.dev>
In-Reply-To: <157087.r898901012@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.r898901012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r818642800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/patch-hdrmerge-CMake.patch b/pkgs/applications/graphics/hdrmerge/patch-hdrmerge-CMake.patch
> @@ -0,0 +1,28 @@
> [...]
> ++    PATHS
> ++    ${ALGLIB_DIR}/lib
> ++    $ENV{ALGLIB_DIR}/lib
> ++    )
> ++
> + 
> + # handle the QUIETLY and REQUIRED arguments and set ALGLIB_FOUND to TRUE if
> + # all listed variables are TRUE

We don't need this file anymore when using fetchpatch.
