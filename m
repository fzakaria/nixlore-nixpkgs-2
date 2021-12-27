From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: 10.1 -> 10.1.1
Date: Mon, 27 Dec 2021 12:24:21 +0000
Message-ID: <152340.patch.40ded2bd35b3@nixpkgs.nixlore.dev>
In-Reply-To: <152340@nixpkgs.nixlore.dev>
References: <152340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152340/commits/40ded2bd35b35d77b124805317009cff64a0a02a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-45105 (#150288)

(cherry picked from commit 2654041a669647257915c96cbe08b4b19fe7e0b6)
---
 pkgs/tools/security/ghidra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 0f4eb9d3a3fc..3aaa3ca44c5d 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -24,12 +24,12 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "ghidra";
-  version = "10.1";
-  versiondate = "20211210";
+  version = "10.1.1";
+  versiondate = "20211221";
 
   src = fetchzip {
     url = "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${version}_build/ghidra_${version}_PUBLIC_${versiondate}.zip";
-    sha256 = "0b4wn2nwxp96dpg3xpabqh74xxv0fhwmqq04wgfjgdh6bavqk86b";
+    sha256 = "1aib24hjfavy31vq0pasbzix9lpqrb90m3hp4n0iakg6ck8jcl5r";
   };
 
   nativeBuildInputs = [
