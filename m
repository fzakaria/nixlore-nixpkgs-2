From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 1.4.0 -> unstable-2022-08-30
Date: Sun, 28 Aug 2022 08:23:31 +0000
Message-ID: <188572.patch.c0e72233c8ca@nixpkgs.nixlore.dev>
In-Reply-To: <188572@nixpkgs.nixlore.dev>
References: <188572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188572/commits/c0e72233c8ca7e6bf70abd58b03364af11f17f6f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sioyek/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
index 49ca23ab3ded..3ea7afcbdeb4 100644
--- a/pkgs/applications/misc/sioyek/default.nix
+++ b/pkgs/applications/misc/sioyek/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sioyek";
-  version = "1.4.0";
+  version = "unstable-2022-08-30";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-F71JXgYaWAye+nlSrZvGjJ4ucvHTx3tPZHRC5QI4QiU=";
+    rev = "8d0a63484334e2cb2b0571a07a3875e6ab6c8916";
+    sha256 = "sha256-29Wxg/VVQPDDzzxKcvMa1+rtiP4bDkPAB/JJsj+F+WQ=";
   };
 
   buildInputs = [ gumbo harfbuzz jbig2dec mupdf mujs openjpeg qt3d qtbase ]
