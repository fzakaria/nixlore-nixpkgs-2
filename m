From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/wizer/default.nix
Date: Mon, 01 Aug 2022 16:21:10 +0000
Message-ID: <184597.patch.9765a3f6415b@nixpkgs.nixlore.dev>
In-Reply-To: <184597@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597/commits/9765a3f6415b0558cb1520412d6c0e9ec29ebbda
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 pkgs/development/tools/wizer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
index d56366cf3a8c..402cef7592cb 100644
--- a/pkgs/development/tools/wizer/default.nix
+++ b/pkgs/development/tools/wizer/default.nix
@@ -27,5 +27,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/bytecodealliance/wizer";
     license = licenses.asl20;
     maintainers = with maintainers; [ lucperkins ];
+    broken = stdenv.isx86_64 && stdenv.isDarwin;
   };
 }
