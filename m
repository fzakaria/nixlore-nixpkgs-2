From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaniko: 1.14.0 -> 1.15.0
Date: Mon, 04 Sep 2023 05:18:54 +0000
Message-ID: <253226.patch.0f847958a5c7@nixpkgs.nixlore.dev>
In-Reply-To: <253226@nixpkgs.nixlore.dev>
References: <253226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253226/commits/0f847958a5c7cc82484155a6739f9ba8ac1ce540
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kaniko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kaniko/default.nix b/pkgs/applications/networking/cluster/kaniko/default.nix
index 089176d7446e0..7c6c76edc0c4e 100644
--- a/pkgs/applications/networking/cluster/kaniko/default.nix
+++ b/pkgs/applications/networking/cluster/kaniko/default.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "kaniko";
-  version = "1.14.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "GoogleContainerTools";
     repo = "kaniko";
     rev = "v${version}";
-    hash = "sha256-sDZg2eKTwy3Y7Uaky4rz7EuU1EKY/S4VAEaj7GMN6Uo=";
+    hash = "sha256-PNAqdeB/ya3i1hRbagpfmpwS0tNRZbWBm9YIXME1HMc=";
   };
 
   vendorHash = null;
