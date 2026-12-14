From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.16.1 -> 0.16.2
Date: Mon, 14 Dec 2026 01:53:51 +0000
Message-ID: <602152.patch.ee684c688877@nixpkgs.nixlore.dev>
In-Reply-To: <602152@nixpkgs.nixlore.dev>
References: <602152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602152/commits/ee684c688877122e37bfadd0af1552bf5f5f4705
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fooyin/fooyin/releases/tag/v0.16.2
https://github.com/fooyin/fooyin/compare/v0.16.1...v0.16.2
---
 pkgs/by-name/fo/fooyin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index d22e26c7a7ac..02f03214f24b 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.16.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9W619dwBnztCetrvuOeMnwKkPIwW5iuzw9s+Hf4f5Ms=";
+    hash = "sha256-NTVNtHVqIBRoC/sLtiQORj1OHTxbJ03mAizErQljqrs=";
   };
 
   __structuredAttrs = true;
