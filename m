From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sumneko-lua-language-server build fails on a Darwin system
Date: Wed, 12 Jan 2022 06:06:41 +0000
Message-ID: <153804.c1010670471@nixpkgs.nixlore.dev>
In-Reply-To: <153804@nixpkgs.nixlore.dev>
References: <153804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153804#issuecomment-1010670471
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d
I tried the latest version of lua-language-server and the build finished successfully for some reason.

Diff
```diff
@@ -4,13 +4,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "sumneko-lua-language-server";
-  version = "2.5.6";
+  version = "unstable-20220111";
 
   src = fetchFromGitHub {
     owner = "sumneko";
     repo = "lua-language-server";
-    rev = version;
-    sha256 = "sha256-dSj3wNbQghiGfqe7dNDbWnbXYLSiG+0mYv2yFmGsAc8=";
+    rev = "141f5d98b593a4eb2c626e2219ac33d91a524a1d";
+    sha256 = "sha256-8xqHAr/K7+jD5dDG/xZ6NHAmcQ39+BVpWo1mV5Eot3M=";
     fetchSubmodules = true;
   };
```
