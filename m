From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python39Packages.python-swiftclient: add SuperSandro2000 as maintainer
Date: Thu, 09 Sep 2021 20:44:18 +0000
Message-ID: <137225.patch.8b0a21605684@nixpkgs.nixlore.dev>
In-Reply-To: <137225@nixpkgs.nixlore.dev>
References: <137225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137225/commits/8b0a21605684b392302695f1e2c7e6e1e952ba3e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-swiftclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index 81de839106cc..b932d5c51e4c 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -29,6 +29,6 @@ buildPythonApplication rec {
     homepage = "https://github.com/openstack/python-swiftclient";
     description = "Python bindings to the OpenStack Object Storage API";
     license = licenses.asl20;
-    maintainers = with maintainers; [ c0deaddict ];
+    maintainers = with maintainers; [ c0deaddict SuperSandro2000 ];
   };
 }
