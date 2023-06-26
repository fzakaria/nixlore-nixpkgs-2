From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] tde.sources: init
Date: Mon, 26 Jun 2023 15:11:18 +0000
Message-ID: <239953.patch.dbd3478dfb97@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/dbd3478dfb97a98de405ba117feca97d13c09898
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a skeleton.
---
 pkgs/desktops/tde/default.nix | 4 ++++
 pkgs/desktops/tde/sources.nix | 2 ++
 2 files changed, 6 insertions(+)
 create mode 100644 pkgs/desktops/tde/sources.nix

diff --git a/pkgs/desktops/tde/default.nix b/pkgs/desktops/tde/default.nix
index 76282c6de5ca..abac6bac4182 100644
--- a/pkgs/desktops/tde/default.nix
+++ b/pkgs/desktops/tde/default.nix
@@ -13,4 +13,8 @@ in {
     inherit (pkgs) fetchurl;
   };
 
+  # Sources
+
+  sources = import ./sources.nix;
+
 })
diff --git a/pkgs/desktops/tde/sources.nix b/pkgs/desktops/tde/sources.nix
new file mode 100644
index 000000000000..2c63c0851048
--- /dev/null
+++ b/pkgs/desktops/tde/sources.nix
@@ -0,0 +1,2 @@
+{
+}
