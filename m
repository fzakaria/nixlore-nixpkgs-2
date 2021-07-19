From: "Christian Mainka" <Christian.Mainka@rub.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joplin-desktop: 2.1.8 -> 2.1.9
Date: Mon, 19 Jul 2021 07:40:48 +0000
Message-ID: <130611.patch.1c1782e90e3c@nixpkgs.nixlore.dev>
In-Reply-To: <130611@nixpkgs.nixlore.dev>
References: <130611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130611/commits/1c1782e90e3c42b158049fea08f68dbb8e9f3f0b
X-GitHub-Login: CheariX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/joplin-desktop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index 1597ae4603e9..527c2f3bab11 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "joplin-desktop";
-  version = "2.1.8";
+  version = "2.1.9";
   name = "${pname}-${version}";
 
   inherit (stdenv.hostPlatform) system;
@@ -16,8 +16,8 @@ let
   src = fetchurl {
     url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.${suffix}";
     sha256 = {
-      x86_64-linux = "076mrssj206fj26wfz0chrsbv58md1kl1lqsa1nhdrqqsnj9vcf7";
-      x86_64-darwin = "0i7rnsmmwikk8wkqlna3867fg2q294cr2cq95mjnqn74kl4pjlg7";
+      x86_64-linux = "1s7zydi90yzafii42m3aaf3niqlmdy2m494j2b3yrz2j26njj4q9";
+      x86_64-darwin = "1pvl08yhcrnrvdybfmkigaidhfrrg42bb6rzv96zyq9w4k0l0lm8";
     }.${system} or throwSystem;
   };
 
