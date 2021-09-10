From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.backports-entry-points-selectable: use backports namespace
Date: Fri, 10 Sep 2021 16:07:58 +0000
Message-ID: <137294.patch.02633095e3c2@nixpkgs.nixlore.dev>
In-Reply-To: <137294@nixpkgs.nixlore.dev>
References: <137294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137294/commits/02633095e3c292cedf8ea35a3e55cbd2cbd4cb37
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backports-entry-points-selectable/default.nix               | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
index 2c1fa41f469b..abf6774ddef2 100644
--- a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
+++ b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "backports.entry_points_selectable" ];
 
+  pythonNamespaces = [ "backports" ];
+
   meta = with lib; {
     description = "Compatibility shim providing selectable entry points for older implementations";
     homepage = "https://github.com/jaraco/backports.entry_points_selectable";
