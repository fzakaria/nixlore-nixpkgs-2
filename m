From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libosmoabis, libosmo-{netif,sccp}: add markuskowa to maintainers
Date: Mon, 15 May 2023 13:12:50 +0000
Message-ID: <232041.patch.292ac0da99fc@nixpkgs.nixlore.dev>
In-Reply-To: <232041@nixpkgs.nixlore.dev>
References: <232041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232041/commits/292ac0da99fc47a38f4ed27f50d2364aea023ff1
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/osmocom/libosmo-netif/default.nix | 5 ++++-
 pkgs/servers/osmocom/libosmo-sccp/default.nix  | 5 ++++-
 pkgs/servers/osmocom/libosmoabis/default.nix   | 5 ++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/osmocom/libosmo-netif/default.nix b/pkgs/servers/osmocom/libosmo-netif/default.nix
index eed212836a36..746e353fe7d2 100644
--- a/pkgs/servers/osmocom/libosmo-netif/default.nix
+++ b/pkgs/servers/osmocom/libosmo-netif/default.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
     homepage = "https://osmocom.org/projects/libosmo-netif/wiki";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ janik ];
+    maintainers = with maintainers; [
+      janik
+      markuskowa
+    ];
   };
 }
diff --git a/pkgs/servers/osmocom/libosmo-sccp/default.nix b/pkgs/servers/osmocom/libosmo-sccp/default.nix
index 80edf0f368f0..64dded983e7c 100644
--- a/pkgs/servers/osmocom/libosmo-sccp/default.nix
+++ b/pkgs/servers/osmocom/libosmo-sccp/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     homepage = "https://osmocom.org/projects/libosmo-sccp";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ janik ];
+    maintainers = with maintainers; [
+      janik
+      markuskowa
+    ];
   };
 }
diff --git a/pkgs/servers/osmocom/libosmoabis/default.nix b/pkgs/servers/osmocom/libosmoabis/default.nix
index 1f55017d1892..dc3d3b3955e5 100644
--- a/pkgs/servers/osmocom/libosmoabis/default.nix
+++ b/pkgs/servers/osmocom/libosmoabis/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/osmocom/libosmo-abis";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ janik ];
+    maintainers = with maintainers; [
+      janik
+      markuskowa
+    ];
   };
 }
