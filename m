From: "Nick Wilburn" <senior.crepe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.27.0 -> 0.27.1
Date: Wed, 07 Jun 2023 00:36:48 +0000
Message-ID: <236379.patch.3ae85ee44b7c@nixpkgs.nixlore.dev>
In-Reply-To: <236379@nixpkgs.nixlore.dev>
References: <236379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236379/commits/3ae85ee44b7c902e427ef4c8b07bbc3b24c8b96f
X-GitHub-Login: ragingpastry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/zarf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/zarf/default.nix b/pkgs/applications/networking/cluster/zarf/default.nix
index b4db7a83a00e..36be321badc9 100644
--- a/pkgs/applications/networking/cluster/zarf/default.nix
+++ b/pkgs/applications/networking/cluster/zarf/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.27.0";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "defenseunicorns";
     repo = "zarf";
     rev = "v${version}";
-    hash = "sha256-AHS9V0vPTA1ltBo6TynZfWjg5eCY1tB7wn4z8WG2EtQ=";
+    hash = "sha256-R9naPTipxok29wRwVNEV66tKDykGyVQPXoWs80+MyGc=";
   };
 
   vendorHash = "sha256-6hd1OEmEQ6bYdYa1UCSXfNDFM1aAiBF6tvPmAMulRyc=";
