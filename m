From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grapejuice: fix pip install
Date: Mon, 28 Aug 2023 23:38:06 +0000
Message-ID: <252054.patch.9cddba95ec1b@nixpkgs.nixlore.dev>
In-Reply-To: <252054@nixpkgs.nixlore.dev>
References: <252054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252054/commits/9cddba95ec1b29b089c614f2e3040b45c4662538
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/grapejuice/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index 9d401cb6162dd..abc882b300b8f 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec  {
     desktop-file-utils
     glib
     wrapGAppsHook
+    python3Packages.pip
   ];
 
   buildInputs = [
