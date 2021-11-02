From: "Cody Allen" <ceedubs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metals: remove maintainer ceedubs (me)
Date: Tue, 02 Nov 2021 14:25:34 +0000
Message-ID: <144248.patch.5001cc738578@nixpkgs.nixlore.dev>
In-Reply-To: <144248@nixpkgs.nixlore.dev>
References: <144248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144248/commits/5001cc738578d2ff8068a1e09c75dd6e78be6c31
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use Scala/Metals, so I'm not a good maintainer for this package. Luckily fabianhjr and tomahna do a great job keeping it up to date 🎉
---
 pkgs/development/tools/metals/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
index c8a35a75c9bf..0746f27fc6fd 100644
--- a/pkgs/development/tools/metals/default.nix
+++ b/pkgs/development/tools/metals/default.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation rec {
     homepage = "https://scalameta.org/metals/";
     license = licenses.asl20;
     description = "Work-in-progress language server for Scala";
-    maintainers = with maintainers; [ ceedubs fabianhjr tomahna ];
+    maintainers = with maintainers; [ fabianhjr tomahna ];
   };
 }
