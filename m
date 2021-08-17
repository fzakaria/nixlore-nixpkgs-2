From: "Winter" <78392041+winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surface-control: remove winterqt from maintainers
Date: Tue, 17 Aug 2021 00:53:38 +0000
Message-ID: <134376.patch.30a9b6352ca5@nixpkgs.nixlore.dev>
In-Reply-To: <134376@nixpkgs.nixlore.dev>
References: <134376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134376/commits/30a9b6352ca53a187e000efb90b4c5350f9f9130
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/surface-control/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/surface-control/default.nix b/pkgs/applications/misc/surface-control/default.nix
index d78904f59880..e4b354845dde 100644
--- a/pkgs/applications/misc/surface-control/default.nix
+++ b/pkgs/applications/misc/surface-control/default.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
       "Control various aspects of Microsoft Surface devices on Linux from the Command-Line";
     homepage = "https://github.com/linux-surface/surface-control";
     license = licenses.mit;
-    maintainers = with maintainers; [ winterqt ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
