From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] googleearth-pro: mark meta.sourceProvenance
Date: Mon, 30 May 2022 17:45:24 +0000
Message-ID: <175502.patch.11a81ea7992d@nixpkgs.nixlore.dev>
In-Reply-To: <175502@nixpkgs.nixlore.dev>
References: <175502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175502/commits/11a81ea7992d23409cb091e96bfc5ed0ac14d299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googleearth-pro/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 950cb236ecbf..6fc8456bea24 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -116,6 +116,7 @@ mkDerivation rec {
     description = "A world sphere viewer";
     homepage = "https://www.google.com/earth/";
     license = licenses.unfree;
+    sourceProvenance = with lib.source-types; [ binaryNativeCode ];
     maintainers = with maintainers; [ friedelino shamilton ];
     platforms = platforms.linux;
     knownVulnerabilities = [ "Includes vulnerable bundled libraries." ];
