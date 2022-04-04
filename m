From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmfmt: 1.2.3 -> 1.3.2
Date: Mon, 04 Apr 2022 16:30:05 +0000
Message-ID: <167202.patch.951c01396e97@nixpkgs.nixlore.dev>
In-Reply-To: <167202@nixpkgs.nixlore.dev>
References: <167202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167202/commits/951c01396e976c6374d994d0bf57794246668c9a
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/asmfmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/asmfmt/default.nix b/pkgs/development/tools/asmfmt/default.nix
index dca74fa76b73..81f7aa764f27 100644
--- a/pkgs/development/tools/asmfmt/default.nix
+++ b/pkgs/development/tools/asmfmt/default.nix
@@ -5,7 +5,7 @@
 
 buildGoPackage rec {
   pname = "asmfmt";
-  version = "1.2.3";
+  version = "1.3.2";
 
   goPackagePath = "github.com/klauspost/asmfmt";
 
@@ -13,7 +13,7 @@ buildGoPackage rec {
     owner = "klauspost";
     repo = "asmfmt";
     rev = "v${version}";
-    sha256 = "0f2cgwxs2b2kpq5348h8hjkcqc40p8ajapzpcy9ia2fsmsn2a2s4";
+    sha256 = "sha256-YxIVqPGsqxvOY0Qz4Jw5FuO9IbplCICjChosnHrSCgc=";
   };
 
   goDeps = ./deps.nix;
