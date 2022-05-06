From: "Bryan Bennett" <Bryan.Bennett@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add bbenne10 as maintainer to nix-direnv
Date: Fri, 06 May 2022 12:49:34 +0000
Message-ID: <171817.patch.4a34dfcbbc9f@nixpkgs.nixlore.dev>
In-Reply-To: <171817@nixpkgs.nixlore.dev>
References: <171817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171817/commits/4a34dfcbbc9fa1da2148cd2987e14fe73f73a4dc
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 12 ++++++++++++
 pkgs/tools/misc/nix-direnv/default.nix |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 868a343fc449..796328ed021e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14447,4 +14447,16 @@
     github = "bryanhonof";
     githubId = 5932804;
   };
+  bbenne10 = {
+    email = "Bryan.Bennett@protonmail.com";
+    matrix = "@bryan.bennett:matrix.org";
+    github = "bbenne10";
+    githubId = 687376;
+    name = "Bryan Bennett";
+    keys = [{
+      # compare with https://keybase.io/bbenne10
+      longkeyid = "rsa2048/0xEF90E3E98B8F5C0B";
+      fingerprint = "41EA 00B4 00F9 6970 1CB2  D3AF EF90 E3E9 8B8F 5C0B";
+    }];
+  };
 }
diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
index ae091c8d386f..b1edb5f505e5 100644
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ b/pkgs/tools/misc/nix-direnv/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://github.com/nix-community/nix-direnv";
     license     = licenses.mit;
     platforms   = platforms.unix;
-    maintainers = with maintainers; [ mic92 ];
+    maintainers = with maintainers; [ mic92 bbenne10 ];
   };
 }
