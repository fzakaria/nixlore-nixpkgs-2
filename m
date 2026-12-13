From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret2: 1.0.8 -> 1.0.9
Date: Sun, 13 Dec 2026 18:36:19 +0000
Message-ID: <601963.patch.689f8f6b9410@nixpkgs.nixlore.dev>
In-Reply-To: <601963@nixpkgs.nixlore.dev>
References: <601963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601963/commits/689f8f6b94102ebea0dbe4fd74fa8e53fcb72246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
index 0210ce919024..5e3bbba67d36 100644
--- a/pkgs/by-name/za/zapret2/package.nix
+++ b/pkgs/by-name/za/zapret2/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret2";
-  version = "1.0.8";
+  version = "1.0.9";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bol-van";
     repo = "zapret2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KyDGFEGYk5w/CT9feikjI0mAe/Sdf3tY68Zi9CdQ/04=";
+    hash = "sha256-OpaseykaTLx+HAHWnqVfJH9NHy2dQkzmQG/KP6bh8a4=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
