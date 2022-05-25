From: "sintemal" <sebastian@sebastianfritsch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-bin: 10.1.1 -> 10.1.4
Date: Wed, 25 May 2022 22:22:02 +0000
Message-ID: <174622.patch.511b94b52514@nixpkgs.nixlore.dev>
In-Reply-To: <174622@nixpkgs.nixlore.dev>
References: <174622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174622/commits/511b94b52514170c8d95cee1a550293d6d6b1154
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d079f3654d1f670044b554af734260c40ac8c24a)
---
 pkgs/tools/security/ghidra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index d65d7abc4de6..a359258f3227 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -24,12 +24,12 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "ghidra";
-  version = "10.1.1";
-  versiondate = "20211221";
+  version = "10.1.4";
+  versiondate = "20220519";
 
   src = fetchzip {
     url = "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${version}_build/ghidra_${version}_PUBLIC_${versiondate}.zip";
-    sha256 = "1aib24hjfavy31vq0pasbzix9lpqrb90m3hp4n0iakg6ck8jcl5r";
+    sha256 = "sha256-cOrmM+uE2ajGaYg9CmDHT3/hje7K9cmsq6u9MjkCHWk=";
   };
 
   nativeBuildInputs = [
