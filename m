From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] Revert "21.11 is Porcupine!"
Date: Mon, 07 Jun 2021 07:49:39 +0000
Message-ID: <126048.patch.8e7956833a28@nixpkgs.nixlore.dev>
In-Reply-To: <126048@nixpkgs.nixlore.dev>
References: <126048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126048/commits/8e7956833a282b37b066fa3a0ab2406aa016d33f
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ff1ded3e2047268a55d3443459cda01cf9242e45.
---
 .version        | 2 +-
 lib/trivial.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.version b/.version
index 835ab5d1893f..b9b543d4254d 100644
--- a/.version
+++ b/.version
@@ -1 +1 @@
-21.11
\ No newline at end of file
+21.05
diff --git a/lib/trivial.nix b/lib/trivial.nix
index e1581f1e91d6..f6f5da5998ff 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -171,7 +171,7 @@ rec {
      On each release the first letter is bumped and a new animal is chosen
      starting with that new letter.
   */
-  codeName = "Porcupine";
+  codeName = "Okapi";
 
   /* Returns the current nixpkgs version suffix as string. */
   versionSuffix =
