From: "rxiao" <ran.xiao@silverpond.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add mediapipe to python-packages
Date: Wed, 19 Oct 2022 06:07:30 +0000
Message-ID: <196708.patch.49febec62c3c@nixpkgs.nixlore.dev>
In-Reply-To: <196708@nixpkgs.nixlore.dev>
References: <196708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196708/commits/49febec62c3cdd6ca844f642213d9f5b366e1803
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d633e5ebdde9..a444b0a8bfbe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5722,6 +5722,8 @@ in {
 
   mediafile = callPackage ../development/python-modules/mediafile { };
 
+  mediapipe = callPackage ../development/python-modules/mediapipe { };  
+    
   mediapy = callPackage ../development/python-modules/mediapy { };
 
   meilisearch = callPackage ../development/python-modules/meilisearch { };
