From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.websocket-client: run nixpkgs-fmt
Date: Wed, 12 Jan 2022 09:05:04 +0000
Message-ID: <154720.patch.302003b7ea24@nixpkgs.nixlore.dev>
In-Reply-To: <154720@nixpkgs.nixlore.dev>
References: <154720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154720/commits/302003b7ea24d882b5f756efa98343609cd393aa
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websocket-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
index 116f45f16dd3..7d59f7f4ea9a 100644
--- a/pkgs/development/python-modules/websocket-client/default.nix
+++ b/pkgs/development/python-modules/websocket-client/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     python-socks
-   ];
+  ];
 
   checkInputs = [
     pytestCheckHook
