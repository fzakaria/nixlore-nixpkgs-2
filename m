From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.4.0 -> 2.5.0
Date: Mon, 22 Aug 2022 11:55:20 +0000
Message-ID: <187808.rc951347909@nixpkgs.nixlore.dev>
In-Reply-To: <187808.patch.34dbaede64a0@nixpkgs.nixlore.dev>
References: <187808@nixpkgs.nixlore.dev> <187808.patch.34dbaede64a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187808#discussion_r951347909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
> @@ -1,90 +1,63 @@
> [...]
> +    "-DBUILD_THIRDPARTY=OFF"
>      (mkFlag jpipLibSupport "BUILD_JPIP")
>      (mkFlag jpipServerSupport "BUILD_JPIP_SERVER")
> -    #(mkFlag opjViewerSupport "BUILD_VIEWER")
> -    "-DBUILD_VIEWER=OFF"
> +    (mkFlag opjViewerSupport "BUILD_VIEWER")
>      (mkFlag openjpegJarSupport "BUILD_JAVA")
> -    (mkFlag jp3dSupport "BUILD_JP3D")

mj2, jpwl and jp3d are deprecated https://github.com/uclouvain/openjpeg#deprecated-components and where removed this release
