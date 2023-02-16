From: "Jordan Isaacs" <mail@jdisaacs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undocker: 1.0.3 -> 1.0.4
Date: Thu, 16 Feb 2023 01:55:12 +0000
Message-ID: <216572.patch.e2d4cf849dd8@nixpkgs.nixlore.dev>
In-Reply-To: <216572@nixpkgs.nixlore.dev>
References: <216572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216572/commits/e2d4cf849dd83be06c2347a0b7e10d0f2f3ab244
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/undocker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
index 25f6b385ac5d..f80642f1e812 100644
--- a/pkgs/tools/misc/undocker/default.nix
+++ b/pkgs/tools/misc/undocker/default.nix
@@ -4,13 +4,13 @@
 }:
 buildGoModule rec {
   pname = "undocker";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromSourcehut {
     owner = "~motiejus";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-SmtM25sijcm5NF0ZrSqrRQDXiLMNp8WGAZX9yKvj1rQ=";
+    hash = "sha256-I+pTbr1lKELyYlyHrx2gB+aeZ3/PmcePQfXu1ckhKAk=";
   };
 
   vendorHash = null;
@@ -18,7 +18,7 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://git.sr.ht/~motiejus/undocker";
     description = "A CLI tool to convert a Docker image to a flattened rootfs tarball";
-    license = licenses.mit;
+    license = licenses.asl20;
     maintainers = with maintainers; [ jordanisaacs ];
   };
 }
