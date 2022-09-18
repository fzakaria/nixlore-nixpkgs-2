From: "Felipe Silva" <felipeqq2@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aria2: add main program
Date: Sun, 18 Sep 2022 15:51:25 +0000
Message-ID: <191813.patch.b17920105418@nixpkgs.nixlore.dev>
In-Reply-To: <191813@nixpkgs.nixlore.dev>
References: <191813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191813/commits/b17920105418e4ac38b11070ee67a776f557742d
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should allow running aria2c with `nix run`.
---
 pkgs/tools/networking/aria2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/aria2/default.nix b/pkgs/tools/networking/aria2/default.nix
index bb70c66b320f..da55481cc439 100644
--- a/pkgs/tools/networking/aria2/default.nix
+++ b/pkgs/tools/networking/aria2/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://aria2.github.io";
     description = "A lightweight, multi-protocol, multi-source, command-line download utility";
+    mainProgram = "aria2c";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ Br1ght0ne koral ];
