From: =?utf-8?q?Eduardo_Quir=C3=B3s?= <39096810+equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix pythonImportsCheck
Date: Mon, 25 Jan 2021 23:56:21 +0000
Message-ID: <110823.patch.d816ef76a96b@nixpkgs.nixlore.dev>
In-Reply-To: <110823@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823/commits/d816ef76a96b63600fcce3866df58f1b3b929be0
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change parameter from "requests" to "legendary"

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/legendary-gl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
index a14a8cdec42f..235dbbba0477 100644
--- a/pkgs/games/legendary-gl/default.nix
+++ b/pkgs/games/legendary-gl/default.nix
@@ -22,7 +22,7 @@ buildPythonApplication rec {
 
   doCheck = false;
 
-  pythonImportsCheck = [ "requests" ];
+  pythonImportsCheck = [ "legendary" ];
 
   meta = with lib; {
     description = "A free and open-source Epic Games Launcher alternative";
