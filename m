From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph.cli: 4.7.8 -> 4.8.7
Date: Wed, 28 Jun 2023 00:51:30 +0000
Message-ID: <240233.patch.dcba8eae0de2@nixpkgs.nixlore.dev>
In-Reply-To: <240233@nixpkgs.nixlore.dev>
References: <240233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240233/commits/dcba8eae0de2c6c7271bfcb905c7ef1e0cf001a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/geph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
index 2b7987fa1e46..550b9b5a1b6d 100644
--- a/pkgs/applications/networking/geph/default.nix
+++ b/pkgs/applications/networking/geph/default.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "4.7.8";
+  version = "4.8.7";
   geph-meta = with lib; {
     description = "A modular Internet censorship circumvention system designed specifically to deal with national filtering.";
     homepage = "https://geph.io";
@@ -31,10 +31,10 @@ in
       owner = "geph-official";
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-DVGbLyFgraQMSIUAqDehF8DqbnvcaeWbuLVgiSQY3KE=";
+      hash = "sha256-E65gHTNX+KqpecdZn6GvDdkpcwmy+HD/8aNwfELot8E=";
     };
 
-    cargoHash = "sha256-uBq6rjUnKEscwhu60HEZffLvuXcArz+AiR52org+qKw=";
+    cargoHash = "sha256-RKSjYyhUck91lg1pk4ZGEhU0nztwcd4b7G3OFsAtx9M=";
 
     nativeBuildInputs = [ perl ];
 
