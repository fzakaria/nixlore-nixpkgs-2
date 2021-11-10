From: "Aadi Bajpai" <hello@aadibajpai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add fortune as the main program
Date: Wed, 10 Nov 2021 07:15:37 +0000
Message-ID: <145316.patch.4f3f62599d38@nixpkgs.nixlore.dev>
In-Reply-To: <145316@nixpkgs.nixlore.dev>
References: <145316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145316/commits/4f3f62599d3892f496831ad4201cb732002ee1b9
X-GitHub-Login: aadibajpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this will make it work with nix run
---
 pkgs/tools/misc/fortune/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 350e28428d4b..6f77c54e30b4 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
   '') ];
 
   meta = with lib; {
+    mainProgram = "fortune";
     description = "A program that displays a pseudorandom message from a database of quotations";
     license = licenses.bsdOriginal;
     platforms = platforms.unix;
