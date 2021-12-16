From: "unrooted" <konrad.root.klawikowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix typo
Date: Thu, 16 Dec 2021 22:34:26 +0000
Message-ID: <151030.patch.d6e18d0897d5@nixpkgs.nixlore.dev>
In-Reply-To: <151030@nixpkgs.nixlore.dev>
References: <151030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151030/commits/d6e18d0897d5a6255e8e6a9353040f11883d4c50
X-GitHub-Login: unrooted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gosh/default.nix      | 2 +-
 pkgs/tools/security/sammler/default.nix   | 2 +-
 pkgs/tools/security/snowcrash/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/gosh/default.nix b/pkgs/tools/security/gosh/default.nix
index d63c36232db2..67c17dc742f5 100644
--- a/pkgs/tools/security/gosh/default.nix
+++ b/pkgs/tools/security/gosh/default.nix
@@ -26,6 +26,6 @@ buildGoModule rec {
     description = "Reverse/bind shell generator";
     homepage = "https://github.com/redcode-labs/GoSH";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab unrooted ];
+    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];
   };
 }
diff --git a/pkgs/tools/security/sammler/default.nix b/pkgs/tools/security/sammler/default.nix
index 3c9c8a60c25b..3d992ad9d5f5 100644
--- a/pkgs/tools/security/sammler/default.nix
+++ b/pkgs/tools/security/sammler/default.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     description = "Tool to extract useful data from documents";
     homepage = "https://github.com/redcode-labs/Sammler";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab unrooted ];
+    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];
   };
 }
diff --git a/pkgs/tools/security/snowcrash/default.nix b/pkgs/tools/security/snowcrash/default.nix
index ee932cea5fec..651a200443be 100644
--- a/pkgs/tools/security/snowcrash/default.nix
+++ b/pkgs/tools/security/snowcrash/default.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     description = "Polyglot payload generator";
     homepage = "https://github.com/redcode-labs/SNOWCRASH";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab unrooted ];
+    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];
   };
 }
