From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sublime-merge:_update_2033_=E2=86=92_2063_and_a?= =?utf-8?q?dd_libcurl_to_application_library_path?=
Date: Fri, 03 Dec 2021 17:36:17 +0000
Message-ID: <146934.rc762125526@nixpkgs.nixlore.dev>
In-Reply-To: <146934.rc759589289@nixpkgs.nixlore.dev>
References: <146934@nixpkgs.nixlore.dev> <146934.rc759589289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146934#discussion_r762125526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -17,7 +17,7 @@ let
>    archSha256 = sha256;
>    arch = "x64";
>  
> -  libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango ];
> +  libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango curl.out ];

> Did you test it?

No, I don't have the time to test every suggestion I give out.

curl.lib gets you only the libraries.
