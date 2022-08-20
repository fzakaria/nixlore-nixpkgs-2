From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] gomi: 1.1.1 -> 1.1.3
Date: Sat, 20 Aug 2022 20:49:19 +0000
Message-ID: <187639.patch.071b27c0cc64@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639/commits/071b27c0cc6453ae0c992074ed4708f78b8fc45c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gomi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/gomi/default.nix b/pkgs/tools/misc/gomi/default.nix
index e205216057fa..1de2c292c4d2 100644
--- a/pkgs/tools/misc/gomi/default.nix
+++ b/pkgs/tools/misc/gomi/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "gomi";
-  version = "1.1.1";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "b4b4r07";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-zLHP6PI2YeW1Fn6OPuMaiAPHOdudfKO4YP3XTh9HXNc=";
+    sha256 = "sha256-XXMBEkcZsrr+zYWP4kbIlYDMleZTB2Mygp8mI9UVU1U=";
   };
 
-  vendorSha256 = "sha256-7Qy7Akp/yP+XbxVQhQuUd1FZ504A3a2BLbHI3eglIqk=";
+  vendorSha256 = "sha256-Y5Kn2rJptOCWCrjJd7JfWcfNDfY72bZHrb98NmEhGEc=";
 
   subPackages = [ "." ];
 
