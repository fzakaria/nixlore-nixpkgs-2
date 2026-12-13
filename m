From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuetorrent: 2.37.0 -> 2.38.0
Date: Sun, 13 Dec 2026 10:43:46 +0000
Message-ID: <601791.patch.0884a10e10a1@nixpkgs.nixlore.dev>
In-Reply-To: <601791@nixpkgs.nixlore.dev>
References: <601791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601791/commits/0884a10e10a19c9b0c9999eeac4dd2a2a5e76a71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vuetorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
index 8789c23f8c50..4867b1e8b388 100644
--- a/pkgs/by-name/vu/vuetorrent/package.nix
+++ b/pkgs/by-name/vu/vuetorrent/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "vuetorrent";
-  version = "2.37.0";
+  version = "2.38.0";
 
   src = fetchFromGitHub {
     owner = "VueTorrent";
     repo = "VueTorrent";
     tag = "v${version}";
-    hash = "sha256-Z34k5GrNF5ybhWSngWzJ8zAT/3v/wj2KmDa3FqyqmxM=";
+    hash = "sha256-KNTHLXYixJRt2GAIWj4dDD3GPnkMMXAm49kJtBT0I7E=";
   };
 
-  npmDepsHash = "sha256-kOq1ocM9OwjDTs38WjrGIpfl5o9REWyChwfBcKJZ/40=";
+  npmDepsHash = "sha256-wg+sr4e0F5vczUKPQlU2Md4smpFxtoTBSRMrDTzqkAQ=";
 
   installPhase = ''
     runHook preInstall
