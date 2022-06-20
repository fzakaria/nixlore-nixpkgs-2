From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/41] fix incorrect hashes
Date: Mon, 20 Jun 2022 12:25:41 +0000
Message-ID: <178320.patch.fb6cb4eb1a2b@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/fb6cb4eb1a2b1e01066cc2926541abc46a39e4b1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/vendored.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
index 6d08f4e9078c..56ed2497ba8b 100644
--- a/pkgs/applications/misc/koreader/vendored.nix
+++ b/pkgs/applications/misc/koreader/vendored.nix
@@ -37,7 +37,7 @@
     url = "https://github.com/curl/curl.git";
     tag = "curl-7_80_0";
     rev = "9e560d11aad028de74addc0d1edfefa5667884f4";
-    hash = "sha256-BW+qr62R+wQ8N88yaR342SdVCA6kee0MJLInlvNmkME=";
+    hash = "sha256-JTgazRsPm4F8RIs38wPq/lC/xhkdzMFuYb65WE94u3Q=";
   };
   czmq = {
     url = "https://github.com/zeromq/czmq.git";
@@ -77,7 +77,7 @@
   harfbuzz = {
     url = "https://github.com/harfbuzz/harfbuzz.git";
     tag = "3.0.0";
-    hash = "sha256-vW9OSgjRc0pd0CVwab3+9fiCw/CXfqjaZ3//Sucxceo=";
+    hash = "sha256-aLz/wzwZMF5fW5kPxNsIz76FNFbwI1hK4sOJQJQeyTM=";
   };
   kobo-usbms = {
     url = "https://github.com/koreader/KoboUSBMS.git";
@@ -178,7 +178,7 @@
     url = "https://github.com/openssl/openssl.git";
     tag = "OpenSSL_1_1_1l";
     rev = "fb047ebc87b18bdc4cf9ddee9ee1f5ed93e56aff";
-    hash = "sha256-ghIx/XDFaDojMxT8CzEqOzrAeA7d0GL6ONh7IouWyo4=";
+    hash = "sha256-kqw27bTZP0WIFaCxDSxT/WTvP7qw2PQGcnaydVRKFro=";
   };
   popen-noshell = {
     url = "https://github.com/famzah/popen-noshell.git";
@@ -214,7 +214,7 @@
     url = "https://github.com/facebook/zstd.git";
     tag = "v1.5.0";
     rev = "a488ba114ec17ea1054b9057c26a046fc122b3b6";
-    hash = "sha256-VMmOQLWN342TWQboBXCPGMBcs3HY7fvc4FiL0HYTIcM=";
+    hash = "sha256-FpK/zI6FAbdiYyWMAQALGQ3rkMkNWHNo0BmsarcaG5w=";
   };
   zsync2 = {
     url = "https://github.com/NiLuJe/zsync2.git";
