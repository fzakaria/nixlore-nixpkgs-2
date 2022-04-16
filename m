From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qpwgraph: 0.2.2 -> 0.2.5
Date: Sat, 16 Apr 2022 23:40:57 +0000
Message-ID: <168985.patch.2acbc3d85257@nixpkgs.nixlore.dev>
In-Reply-To: <168985@nixpkgs.nixlore.dev>
References: <168985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168985/commits/2acbc3d8525706135513397ca139b8290a90f5ad
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qpwgraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/qpwgraph/default.nix b/pkgs/applications/audio/qpwgraph/default.nix
index 860eca652e7a..9d5c3dead037 100644
--- a/pkgs/applications/audio/qpwgraph/default.nix
+++ b/pkgs/applications/audio/qpwgraph/default.nix
@@ -5,14 +5,14 @@
 
 mkDerivation rec {
   pname = "qpwgraph";
-  version = "0.2.2";
+  version = "0.2.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "rncbc";
     repo = "qpwgraph";
     rev = "v${version}";
-    sha256 = "sha256-BBvF1L3IqkYqSghHxcbwOBizdu6GtxaWof3Q/bc+aTY=";
+    sha256 = "sha256-OYIBlTO1vXmmY4/ZacvsEQ5EnOfetBvnG2v5xL44czY=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
