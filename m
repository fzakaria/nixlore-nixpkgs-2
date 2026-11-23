From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-desktop: 2.1.0-pre1-unstable-2026-11-07 -> 2.1.0-pre2-unstable-2026-12-12
Date: Mon, 23 Nov 2026 08:52:40 +0000
Message-ID: <592024.patch.1959332ae415@nixpkgs.nixlore.dev>
In-Reply-To: <592024@nixpkgs.nixlore.dev>
References: <592024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592024/commits/1959332ae415062b034b31f6ace1c2ac79ff9b5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 23e01c8d0ddc..0757077b3e46 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jellyfin-desktop";
-  version = "2.1.0-pre1-unstable-2026-11-07";
+  version = "2.1.0-pre2-unstable-2026-12-12";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-desktop";
-    rev = "3fa72e5df57ab52c907b65bb42f2a05b7ae25cd6";
-    hash = "sha256-vxWqt9Xa/cggdfZMqzHhbQ0TTXfKaZ6jlHx8Lcg2rQQ=";
+    rev = "54f3961b82760dfd3bc20ef1cbd66a4d9d6d0527";
+    hash = "sha256-ocWlVp9kpXJEKCEEyhKalEfWrdJrgejniNrCgCQ40Ic=";
     fetchSubmodules = true;
   };
   patches = [
