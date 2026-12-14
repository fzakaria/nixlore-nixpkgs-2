From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web-ext: 10.9.0 -> 10.10.0
Date: Mon, 14 Dec 2026 01:58:20 +0000
Message-ID: <602153.patch.737df30b3143@nixpkgs.nixlore.dev>
In-Reply-To: <602153@nixpkgs.nixlore.dev>
References: <602153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602153/commits/737df30b3143a4e7d8069eec22c959827ea3a013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/web-ext/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/web-ext/package.nix b/pkgs/by-name/we/web-ext/package.nix
index d4a34f872c0f..35e9c2186025 100644
--- a/pkgs/by-name/we/web-ext/package.nix
+++ b/pkgs/by-name/we/web-ext/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "web-ext";
-  version = "10.9.0";
+  version = "10.10.0";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "web-ext";
     rev = version;
-    hash = "sha256-b/KmejL08ZgppvDr5K/AMABCoQn6MUW9RZDSA48/CPg=";
+    hash = "sha256-Iu2V2/RQdffAGZOLJ1UTxZJCXrWR6PR11A82UzVsI8k=";
   };
 
-  npmDepsHash = "sha256-6Ru+jVIpHlCM0CIdgVqx3uZ7HuFDJxtpd5zne89phAo=";
+  npmDepsHash = "sha256-svN0vOmkJVbY0dAhrBeIlghTv5NhNJrgLVSRQ6bAvmY=";
 
   npmBuildFlags = [ "--production" ];
 
