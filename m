From: "Jakub Pawlowicz" <contact@jakubpawlowicz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openxcom: 1.0.0.2019.10.18 -> 1.0.0.2023.08.12
Date: Thu, 29 Dec 2022 21:05:46 +0000
Message-ID: <208280.patch.e53ffbdbeeab@nixpkgs.nixlore.dev>
In-Reply-To: <208280@nixpkgs.nixlore.dev>
References: <208280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208280/commits/e53ffbdbeeab863c4893ca50d620961ddcc37074
X-GitHub-Login: jakubpawlowicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates openxcom to the latest version available.
---
 pkgs/games/openxcom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/openxcom/default.nix b/pkgs/games/openxcom/default.nix
index ce9d098082d5..5aafbb957bb3 100644
--- a/pkgs/games/openxcom/default.nix
+++ b/pkgs/games/openxcom/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openxcom";
-  version = "1.0.0.2019.10.18";
+  version = "1.0.0.2023.08.12";
 
   src = fetchFromGitHub {
     owner = "OpenXcom";
     repo = "OpenXcom";
-    rev = "f9853b2cb8c8f741ac58707487ef493416d890a3";
-    hash = "sha256-APv49ZT94oeM4KVKGtUdoQ1t8Ly8lsocr+FqXiRXbk0=";
+    rev = "bd632cc8569a57fdc3b68ce53f6ea850422ec5ac";
+    hash = "sha256-ouYZ4rAEluqeP+ZUrbEZwCpXCw0cZLWsf1GbIE3jaTc=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
