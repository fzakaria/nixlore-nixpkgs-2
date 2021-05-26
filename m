From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/49] make-c-wrapper: Remove trailing whitespace (editorconfig)
Date: Wed, 26 May 2021 23:50:15 +0000
Message-ID: <124556.patch.131ed20b2f8b@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/131ed20b2f8b937e0ff0fffae1dcde8d699ce0e1
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-c-wrapper.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-c-wrapper.sh b/pkgs/build-support/setup-hooks/make-c-wrapper.sh
index 6f024b3356c3..e018e4f161d7 100644
--- a/pkgs/build-support/setup-hooks/make-c-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-c-wrapper.sh
@@ -13,7 +13,7 @@
 # To debug a binary wrapper after you compiled it, use the `strings` command
 
 escape_string_literal() {
-    # We need to make sure that special characters are escaped 
+    # We need to make sure that special characters are escaped
     # before trying to create C string literals
     result=${1//$'\\'/$'\\\\'}
     result=${result//\"/'\"'}
