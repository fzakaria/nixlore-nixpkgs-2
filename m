From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/41] koreader/vendored.nix: provide explicit rev= value for curl, openssl, and zstd
Date: Mon, 20 Jun 2022 12:25:39 +0000
Message-ID: <178320.patch.d16388c5f304@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/d16388c5f304357c899f4ef9dd6975b4e9c0360b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/vendored.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
index a819528d67a6..6d08f4e9078c 100644
--- a/pkgs/applications/misc/koreader/vendored.nix
+++ b/pkgs/applications/misc/koreader/vendored.nix
@@ -36,7 +36,8 @@
   curl = {
     url = "https://github.com/curl/curl.git";
     tag = "curl-7_80_0";
-    hash = "sha256-JTgazRsPm4F8RIs38wPq/lC/xhkdzMFuYb65WE94u3Q=";
+    rev = "9e560d11aad028de74addc0d1edfefa5667884f4";
+    hash = "sha256-BW+qr62R+wQ8N88yaR342SdVCA6kee0MJLInlvNmkME=";
   };
   czmq = {
     url = "https://github.com/zeromq/czmq.git";
@@ -176,7 +177,8 @@
   openssl = {
     url = "https://github.com/openssl/openssl.git";
     tag = "OpenSSL_1_1_1l";
-    hash = "sha256-kP+Ef9rYgbbgAUP6bDcQXSWcxsvYDuOsF26SP7dzrS4=";
+    rev = "fb047ebc87b18bdc4cf9ddee9ee1f5ed93e56aff";
+    hash = "sha256-ghIx/XDFaDojMxT8CzEqOzrAeA7d0GL6ONh7IouWyo4=";
   };
   popen-noshell = {
     url = "https://github.com/famzah/popen-noshell.git";
@@ -211,7 +213,8 @@
   zstd = {
     url = "https://github.com/facebook/zstd.git";
     tag = "v1.5.0";
-    hash = "sha256-FpK/zI6FAbdiYyWMAQALGQ3rkMkNWHNo0BmsarcaG5w=";
+    rev = "a488ba114ec17ea1054b9057c26a046fc122b3b6";
+    hash = "sha256-VMmOQLWN342TWQboBXCPGMBcs3HY7fvc4FiL0HYTIcM=";
   };
   zsync2 = {
     url = "https://github.com/NiLuJe/zsync2.git";
