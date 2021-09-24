From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Fri, 24 Sep 2021 05:17:23 +0000
Message-ID: <138894.rc715322340@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714294900@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714294900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r715322340
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -17,17 +55,34 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Hack to fix the RPATH.
> +  # Hack to fix the RPATH
>    preFixup = "rm -rf */.libs";
>  
> -  meta = {
> +  IVY_HOME = "/build/.ant";
> +  JAVA_HOME = "${openjdk}";

Have you pushed the latest version? Currently GitHub only shows me one mention of JAVA_HOME in the code.
