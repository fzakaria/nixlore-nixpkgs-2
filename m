From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] irrd: maintained by wdz
Date: Tue, 12 Sep 2023 13:24:25 +0000
Message-ID: <254753.patch.b5f730c20fb3@nixpkgs.nixlore.dev>
In-Reply-To: <254753@nixpkgs.nixlore.dev>
References: <254753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254753/commits/b5f730c20fb397e824c25b1b3369821a70757f1d
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/irrd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
index 1ba0c158331f..aef559d4e227 100644
--- a/pkgs/servers/misc/irrd/default.nix
+++ b/pkgs/servers/misc/irrd/default.nix
@@ -153,7 +153,7 @@ py.pkgs.buildPythonPackage rec {
     description = "An Internet Routing Registry database server, processing IRR objects in the RPSL format";
     license = licenses.mit;
     homepage = "https://github.com/irrdnet/irrd";
-    maintainers = with maintainers; [ netali yuka ];
+    maintainers = teams.wdz.members;
   };
 }
 
