From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] newlib: add description + homepage
Date: Thu, 09 Dec 2021 19:58:57 +0000
Message-ID: <149914.patch.c5590fa203e2@nixpkgs.nixlore.dev>
In-Reply-To: <149914@nixpkgs.nixlore.dev>
References: <149914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149914/commits/c5590fa203e2f82cf3f2da84ad5aa78c564c7217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/newlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index 60ad50a8e4f7..e673577451da 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -49,4 +49,9 @@ stdenv.mkDerivation rec {
     incdir = "/${stdenv.targetPlatform.config}/include";
     libdir = "/${stdenv.targetPlatform.config}/lib";
   };
+
+  meta = {
+    description = "C library intended for use on embedded systems";
+    homepage = "https://sourceware.org/newlib/";
+  };
 }
