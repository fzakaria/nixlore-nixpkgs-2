From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] installer: remove reference to non existing doc option
Date: Mon, 19 Jun 2023 16:25:10 +0000
Message-ID: <238618.patch.859207f1d482@nixpkgs.nixlore.dev>
In-Reply-To: <238618@nixpkgs.nixlore.dev>
References: <238618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238618/commits/859207f1d482728d337dd3499664f2ae64bdba25
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 649205817211..75918fc36c7a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -340,9 +340,6 @@ let
             desktop-file-utils
             docbook5
             docbook_xsl_ns
-            (docbook-xsl-ns.override {
-              withManOptDedupPatch = true;
-            })
             kbd.dev
             kmod.dev
             libarchive.dev
