From: "siph" <dawkins.chris.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zscroll: add changelog to meta
Date: Mon, 10 Oct 2022 19:35:03 +0000
Message-ID: <195400.patch.38b7c72499ef@nixpkgs.nixlore.dev>
In-Reply-To: <195400@nixpkgs.nixlore.dev>
References: <195400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195400/commits/38b7c72499efa0f9eee0c248037c2d6d3b370f3a
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zscroll/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/zscroll/default.nix b/pkgs/applications/misc/zscroll/default.nix
index 0f0180bfb49d..593dfd6b7432 100644
--- a/pkgs/applications/misc/zscroll/default.nix
+++ b/pkgs/applications/misc/zscroll/default.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication rec {
     description = "A text scroller for use with panels and shells";
     homepage = "https://github.com/noctuid/zscroll";
     license = licenses.gpl3;
+    changelog = "https://github.com/noctuid/zscroll/blob/${version}/Changelog.org";
     platforms = platforms.all;
   };
 }
