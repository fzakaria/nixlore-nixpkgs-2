From: "Holiu" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: rename Holiu0618 -> Holiu618
Date: Sat, 12 Dec 2026 19:06:33 +0000
Message-ID: <601482.patch.8df9523de06c@nixpkgs.nixlore.dev>
In-Reply-To: <601482@nixpkgs.nixlore.dev>
References: <601482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601482/commits/8df9523de06c5e23ccd92192204522d9dade7c10
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f097cc5ccac6209de674aff467e10be47c7cf42)
---
 maintainers/maintainer-list.nix          | 4 ++--
 pkgs/by-name/no/notepad-next/package.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4cdbaccb5a6a..db394add085a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11042,9 +11042,9 @@
     github = "HolgerPeters";
     githubId = 4097049;
   };
-  Holiu0618 = {
+  Holiu618 = {
     email = "zvttt9db@anonaddy.me";
-    github = "Holiu0618";
+    github = "Holiu618";
     githubId = 165534185;
     name = "Holiu";
   };
diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
index 72ed17c8c341..1d67e743ecfe 100644
--- a/pkgs/by-name/no/notepad-next/package.nix
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform, reimplementation of Notepad++";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ Holiu0618 ];
+    maintainers = with lib.maintainers; [ Holiu618 ];
     broken = stdenv.hostPlatform.isAarch64;
     mainProgram = "NotepadNext";
   };
