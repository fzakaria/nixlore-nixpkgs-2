From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chicken.chinkenEggs.test: init at 1.2
Date: Sat, 01 Apr 2023 19:08:52 +0000
Message-ID: <224263.patch.f95631853137@nixpkgs.nixlore.dev>
In-Reply-To: <224263@nixpkgs.nixlore.dev>
References: <224263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224263/commits/f9563185313726370a723783afd8ebba5433fa99
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/eggs.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/eggs.nix b/pkgs/development/compilers/chicken/5/eggs.nix
index 83bfc1cbb718..aa5a88e15b0d 100644
--- a/pkgs/development/compilers/chicken/5/eggs.nix
+++ b/pkgs/development/compilers/chicken/5/eggs.nix
@@ -497,6 +497,16 @@ rec {
     ];
   };
 
+  test = eggDerivation {
+    name = "test-1.2";
+
+    src = fetchegg {
+      name = "test";
+      version = "1.2";
+      sha256 = "005bcb0ae0dbab2144fe72effb8f3f9ada593bfdf29aa1c44fae7f6b1b51b5ec";
+    };
+  };
+
   uri-common = eggDerivation {
     name = "uri-common-2.0";
 
