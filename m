From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] tried to fix whitespaces
Date: Mon, 30 Jan 2023 15:48:04 +0000
Message-ID: <213598.patch.7115c3aeabff@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598/commits/7115c3aeabff279641d799506db7f053a1de9b92
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/concord/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
index 3c6215fea78a..2cb12efc0a9e 100644
--- a/pkgs/development/libraries/concord/default.nix
+++ b/pkgs/development/libraries/concord/default.nix
@@ -11,13 +11,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
   };
 
-  buildInputs = [ 
-    curl 
-  ];
+buildInputs = [ 
+ curl 
+];
 
-  installFlags = [ 
-    "PREFIX=${"out"}" 
-  ];
+installFlags = [ 
+ "PREFIX=${"out"}" 
+];
 
   meta = with lib; {
     description = "A Discord API wrapper library made in C";
