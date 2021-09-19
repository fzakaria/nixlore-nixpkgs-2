From: "alex" <amk@amk.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maddy: remove maintainer
Date: Sun, 19 Sep 2021 08:41:05 +0000
Message-ID: <138508.patch.0f0024d5aa4f@nixpkgs.nixlore.dev>
In-Reply-To: <138508@nixpkgs.nixlore.dev>
References: <138508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138508/commits/0f0024d5aa4fa10f93cdcc76fbb667ebb0b5fe66
X-GitHub-Login: lxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/maddy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/maddy/default.nix b/pkgs/servers/maddy/default.nix
index 88631112fa1c..bb184f988c8a 100644
--- a/pkgs/servers/maddy/default.nix
+++ b/pkgs/servers/maddy/default.nix
@@ -33,6 +33,6 @@ buildGoModule rec {
     description = "Composable all-in-one mail server";
     homepage = "https://foxcpp.dev/maddy";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ lxea ];
+    maintainers = with maintainers; [];
   };
 }
