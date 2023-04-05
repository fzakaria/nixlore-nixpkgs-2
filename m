From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.nitime: 0.9 -> 0.10.1
Date: Wed, 05 Apr 2023 06:48:03 +0000
Message-ID: <224779.patch.b6bc7b2d7938@nixpkgs.nixlore.dev>
In-Reply-To: <224779@nixpkgs.nixlore.dev>
References: <224779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224779/commits/b6bc7b2d79385520ddc70b118b902f5bb9da1667
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nitime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
index 6ef5b735af0b..7e6d122e7e5e 100644
--- a/pkgs/development/python-modules/nitime/default.nix
+++ b/pkgs/development/python-modules/nitime/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "nitime";
-  version = "0.9";
+  version = "0.10.1";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-bn2QrbsfqUJim84vH5tt5T6h3YsGAlgu9GCMiNQ0OHQ=";
+    hash = "sha256-NnoVrSt6MTTcNup1e+/1v5JoHCYcycuQH4rHLzXJt+Y=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
