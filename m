From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] mozc: add qtwayland
Date: Sun, 27 Aug 2023 03:32:27 +0000
Message-ID: <251706.patch.42f18fb95413@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/42f18fb95413461f9ee8d59af1f36cec0105c481
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index 48244f825f1d7..9759309c78fa6 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -7,6 +7,7 @@
 , pkg-config
 , python3
 , qtbase
+, qtwayland
 , ruby
 , wrapQtAppsHook
 }:
@@ -117,7 +118,7 @@ buildBazelPackage {
     wrapQtAppsHook
   ];
 
-  buildInputs = [ qtbase ];
+  buildInputs = [ qtbase qtwayland ];
 
   preBuild = ''
     cd mozc/src
