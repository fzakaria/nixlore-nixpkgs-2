From: "Alex" <74795488+alyaeanyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Package -> python3Packages
Date: Fri, 13 Aug 2021 15:44:57 +0000
Message-ID: <133781.patch.82fc15e6ae1e@nixpkgs.nixlore.dev>
In-Reply-To: <133781@nixpkgs.nixlore.dev>
References: <133781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133781/commits/82fc15e6ae1e45711851f0528576b6679b031746
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/friture/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
index 5be36b22b804..8383bdbebc67 100644
--- a/pkgs/applications/audio/friture/default.nix
+++ b/pkgs/applications/audio/friture/default.nix
@@ -1,7 +1,7 @@
-{ lib, fetchFromGitHub, python39Packages, wrapQtAppsHook }:
+{ lib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
 
 let
-  py = python39Packages;
+  py = python3Packages;
 in py.buildPythonApplication rec {
   pname = "friture";
   version = "0.47";
