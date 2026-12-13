From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdownloader: 4.2.0 -> 4.3.0
Date: Sun, 13 Dec 2026 21:01:05 +0000
Message-ID: <602036.patch.2ac5960b7825@nixpkgs.nixlore.dev>
In-Reply-To: <602036@nixpkgs.nixlore.dev>
References: <602036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602036/commits/2ac5960b7825ef7a4252a4966a67e8d8f9ddb03b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index 6c349d543a2e..4e336e731133 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "ytDownloader";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "ytDownloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u5uDb7xmzQ2LsSJ/P4yJx0BghfbPnOyLbFUP01hHch4=";
+    hash = "sha256-rxqk3n1fZlyB59Zmih3u7e9lqVXYsLazwKf6srODf7A=";
   };
 
-  npmDepsHash = "sha256-edddVHofcHktEBwr9SURGTsfEOR0Gh9OG/ojHcijXK8=";
+  npmDepsHash = "sha256-ovlJhndus3oXtyxzJwwtkG2WT8PU1Ne6OV2j1UQSS2k=";
   makeCacheWritable = true;
 
   nativeBuildInputs = [
