From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests formats: fix due to tomlkit output change
Date: Sun, 10 Apr 2022 09:42:20 +0000
Message-ID: <168116.patch.22d88a21e975@nixpkgs.nixlore.dev>
In-Reply-To: <168116@nixpkgs.nixlore.dev>
References: <168116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168116/commits/22d88a21e975dc60e8f67a0ce487df601f23c28b
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/tests/formats.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 99b88d36ec3c..6ace13044b4c 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -165,9 +165,6 @@ in runBuildTests {
 
       [attrs]
       foo = "foo"
-
-      [level1]
-      [level1.level2]
       [level1.level2.level3]
       level4 = "deep"
     '';
