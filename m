From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-files: 47 -> 48
Date: Sun, 13 Dec 2026 16:09:00 +0000
Message-ID: <601911.patch.3071bf7ad78d@nixpkgs.nixlore.dev>
In-Reply-To: <601911@nixpkgs.nixlore.dev>
References: <601911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601911/commits/3071bf7ad78d2fb4abbd296d6e284b1ca18cff87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-files/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-files/package.nix b/pkgs/by-name/co/cockpit-files/package.nix
index 9f8631f7aa64..9bb4f9777b56 100644
--- a/pkgs/by-name/co/cockpit-files/package.nix
+++ b/pkgs/by-name/co/cockpit-files/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit-files";
-  version = "47";
+  version = "48";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit-files";
     tag = finalAttrs.version;
-    hash = "sha256-IfILM0ZCo2eX+i25e+bXuYh8xbf6oIZgRipaXSOQfSU=";
+    hash = "sha256-tPdU1Eyr6qGAdcRlBp4MeBGRs4iPK71N0JA/XjCeIgo=";
 
     fetchSubmodules = true;
     postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";
