From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] usql: add anthonyroussel to maintainers
Date: Mon, 12 Sep 2022 21:02:06 +0000
Message-ID: <190977.patch.49426793cd94@nixpkgs.nixlore.dev>
In-Reply-To: <190977@nixpkgs.nixlore.dev>
References: <190977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190977/commits/49426793cd9422a6bfcaa53bcbdfba8a19e5dd0f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/usql/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
index 201eefe17505..166a4e1d3019 100644
--- a/pkgs/applications/misc/usql/default.nix
+++ b/pkgs/applications/misc/usql/default.nix
@@ -56,9 +56,8 @@ buildGoModule rec {
     description = "Universal command-line interface for SQL databases";
     homepage = "https://github.com/xo/usql";
     license = licenses.mit;
-    maintainers = with maintainers; [ georgyo ];
+    maintainers = with maintainers; [ georgyo anthonyroussel ];
     # usql does not build on ARM.
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
-
 }
