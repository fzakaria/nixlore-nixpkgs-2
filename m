From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hatch-nodejs-version: remove full stop from description
Date: Mon, 26 Sep 2022 13:34:53 +0000
Message-ID: <193032.patch.ea8d67487c9b@nixpkgs.nixlore.dev>
In-Reply-To: <193032@nixpkgs.nixlore.dev>
References: <193032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193032/commits/ea8d67487c9be2013299eeac4462a2bb274f2240
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 .../development/python-modules/hatch-nodejs-version/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hatch-nodejs-version/default.nix b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
index 77b66574078b..6095b696ad78 100644
--- a/pkgs/development/python-modules/hatch-nodejs-version/default.nix
+++ b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Plugins for dealing with NodeJS versions.";
+    description = "Plugins for dealing with NodeJS versions";
     homepage = "https://github.com/agoose77/hatch-nodejs-version";
     license = licenses.mit;
     maintainers = with maintainers; [ cpcloud ];
