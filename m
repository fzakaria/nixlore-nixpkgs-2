From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliza: 1.48.10 -> 1.98.31
Date: Tue, 28 Jul 2020 14:59:44 +0000
Message-ID: <94084.patch.9b36abef65f5@nixpkgs.nixlore.dev>
In-Reply-To: <94084@nixpkgs.nixlore.dev>
References: <94084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94084/commits/9b36abef65f5a62a5a6bfaf4484a2e846ae95710
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/aliza/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
index 279f602e3fd5..e5afd31bb402 100644
--- a/pkgs/applications/science/medicine/aliza/default.nix
+++ b/pkgs/applications/science/medicine/aliza/default.nix
@@ -3,11 +3,11 @@
 with stdenv.lib;
 stdenv.mkDerivation {
   pname = "aliza";
-  version = "1.48.10";
+  version = "1.98.31";
   src = fetchurl {
     # See https://www.aliza-dicom-viewer.com/download
-    url = "https://drive.google.com/uc?export=download&id=16WEScARaSrzJpJkyGuOUxDF95eUwGyET";
-    sha256 = "1ls16cwd0fmb5axxmy9lgf8cqrf7g7swm26f0gr2vqp4z9bw6qn3";
+    url = "https://drive.google.com/u/0/uc?id=1VPUi10jUm3SjylVokWNxkpzOsHyJTP6_&export=download";
+    sha256 = "0x2jr38s0rhl1jnsglay1vd1iyzlcwgi1njc5hb0m94xslrkqf9a";
     name = "aliza.rpm";
   };
 
