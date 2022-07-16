From: "Jocelyn Thode" <jocelyn.thode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-node-shell: add jocelynthode as maintainer
Date: Sat, 16 Jul 2022 16:05:15 +0000
Message-ID: <181742.patch.65cbf4ba1b46@nixpkgs.nixlore.dev>
In-Reply-To: <181742@nixpkgs.nixlore.dev>
References: <181742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181742/commits/65cbf4ba1b4627627c4838412df2772fddee060a
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubectl-node-shell/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
index 148d308c4f10..031fa0c21b77 100644
--- a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Exec into node via kubectl";
     homepage = "https://github.com/kvaps/kubectl-node-shell";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ jocelynthode ];
     platforms = platforms.linux;
   };
 }
