From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4ti2: 1.6.9 -> 1.6.10
Date: Sun, 07 May 2023 17:30:02 +0000
Message-ID: <230552.patch.a43a9a3d18a7@nixpkgs.nixlore.dev>
In-Reply-To: <230552@nixpkgs.nixlore.dev>
References: <230552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230552/commits/a43a9a3d18a702fb2eec9b0579de16b2dad92f37
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9216e3e4f02ebbfe4ba15a30713fb2a0885c00c)
---
 pkgs/applications/science/math/4ti2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/4ti2/default.nix b/pkgs/applications/science/math/4ti2/default.nix
index bb6a89385ce0..9424612c7587 100644
--- a/pkgs/applications/science/math/4ti2/default.nix
+++ b/pkgs/applications/science/math/4ti2/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec{
   pname = "4ti2";
-  version = "1.6.9";
+  version = "1.6.10";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "Release_${builtins.replaceStrings ["."] ["_"] version}";
-    hash = "sha256-cywneIM0sHt1iQsNfjyQDoDfdRjxpz4l3rfysi9YN20=";
+    hash = "sha256-Rz8O1Tf81kzpTGPq7dkZJvv444F1/VqKu7VuRvH59kQ=";
   };
 
   nativeBuildInputs = [
