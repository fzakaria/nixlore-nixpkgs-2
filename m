From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.meshtastic: add pytap2 input
Date: Fri, 06 Jan 2023 23:32:56 +0000
Message-ID: <209394.patch.d486c48ec999@nixpkgs.nixlore.dev>
In-Reply-To: <209394@nixpkgs.nixlore.dev>
References: <209394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209394/commits/d486c48ec9992a795559a76019ad1fc5df6314d0
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meshtastic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/meshtastic/default.nix b/pkgs/development/python-modules/meshtastic/default.nix
index 534623abccdd..0fbfdfb0833c 100644
--- a/pkgs/development/python-modules/meshtastic/default.nix
+++ b/pkgs/development/python-modules/meshtastic/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage rec {
     setuptools
     tabulate
     timeago
+    pytap2
   ];
 
   passthru.optional-dependencies = {
