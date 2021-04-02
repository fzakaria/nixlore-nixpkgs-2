From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duf: 0.6.0 -> 0.6.1
Date: Fri, 02 Apr 2021 19:44:36 +0000
Message-ID: <118356.patch.d75eba8e1c82@nixpkgs.nixlore.dev>
In-Reply-To: <118356@nixpkgs.nixlore.dev>
References: <118356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118356/commits/d75eba8e1c824ed2f08f69b69c1728f32896a6e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/duf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/duf/default.nix b/pkgs/tools/misc/duf/default.nix
index ee3573f9f458..58ec1c5f1c8e 100644
--- a/pkgs/tools/misc/duf/default.nix
+++ b/pkgs/tools/misc/duf/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "duf";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "muesli";
     repo = "duf";
     rev = "v${version}";
-    sha256 = "sha256-Wm3gfir6blQFLLi+2bT5Y/5tf7qUxEddJQ7tCYfBGgM=";
+    sha256 = "sha256-Uv7c4OhY+pblivypJBqSh/az3d5WybcOckB4HvO9/+s=";
   };
 
-  vendorSha256 = "0icxy6wbqjqawr6i5skwp1z37fq303p8f95crd8lwn6pjjiqzk4i";
+  vendorSha256 = "sha256-A1rUC1dnlm3gZYjnwA/XQONSgaVjebFJfP2U5r2No94=";
 
   buildFlagsArray = [ "-ldflags=-s -w -X=main.Version=${version}" ];
 
