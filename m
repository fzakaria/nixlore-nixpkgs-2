From: "georgewhewell" <georgerw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-miio/default.nix
Date: Sun, 04 Oct 2020 18:20:52 +0000
Message-ID: <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
In-Reply-To: <99585@nixpkgs.nixlore.dev>
References: <99585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99585/commits/fbb0517aa3d2bdb1712341292218e20c50b4d507
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/python-miio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
index 0e8fbbd7fcc5..e34f83b7b393 100644
--- a/pkgs/development/python-modules/python-miio/default.nix
+++ b/pkgs/development/python-modules/python-miio/default.nix
@@ -13,6 +13,7 @@
 , netifaces
 , croniter
 , importlib-metadata
+, lib
 }:
 
 buildPythonPackage rec {
