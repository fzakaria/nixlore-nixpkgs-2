From: =?utf-8?q?Patryk_Nied=C5=BAwiedzi=C5=84ski?= <pniedzwiedzinski19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change Brave app name
Date: Sat, 26 Sep 2020 12:00:19 +0000
Message-ID: <98853.patch.05d04758adab@nixpkgs.nixlore.dev>
In-Reply-To: <98853@nixpkgs.nixlore.dev>
References: <98853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98853/commits/05d04758adab60b9b370b975f305db3dcba80350
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/brave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index d16d931e4781..9730d3ef7ed4 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -181,8 +181,8 @@ let
     sourceRoot = "Brave Browser.app";
 
     installPhase = ''
-      mkdir -p $out/Applications/Brave-Browser.app
-      cp -R . $out/Applications/Brave-Browser.app
+      mkdir -p $out/Applications/Brave.app
+      cp -R . $out/Applications/Brave.app
     '';
   };
 
