From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blahaj: 2.0.2 -> 2.1.0
Date: Fri, 30 Jun 2023 03:54:28 +0000
Message-ID: <240647.patch.6579b42989b9@nixpkgs.nixlore.dev>
In-Reply-To: <240647@nixpkgs.nixlore.dev>
References: <240647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240647/commits/6579b42989b94b2973ad0fde08ea0df360f3a291
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added myself to list of maintainers.
---
 pkgs/tools/misc/blahaj/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/blahaj/default.nix b/pkgs/tools/misc/blahaj/default.nix
index 181b5c10babd..1b0e5ff839ea 100644
--- a/pkgs/tools/misc/blahaj/default.nix
+++ b/pkgs/tools/misc/blahaj/default.nix
@@ -5,19 +5,19 @@
 
 crystal.buildCrystalPackage rec {
   pname = "blahaj";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "BLAHAJ";
     rev = "v${version}";
-    hash = "sha256-drdC507lIYanHS7fneW9Xwqmyr6f1oGF1+xeYQ2DzKA=";
+    hash = "sha256-rX6isAIlpNDBOGLmtvRXmqY90ByFfXeYI0HAAPIMXf8=";
   };
 
   meta = with lib; {
     description = "Gay sharks at your local terminal - lolcat-like CLI tool";
     homepage = "https://blahaj.queer.software";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ aleksana ];
+    maintainers = with maintainers; [ aleksana cafkafk ];
   };
 }
