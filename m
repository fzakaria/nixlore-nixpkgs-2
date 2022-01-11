From: "Bailey Hayes" <bhayes@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kube3d: add darwin platforms
Date: Tue, 11 Jan 2022 00:23:38 +0000
Message-ID: <154357.patch.c4260c76cf8f@nixpkgs.nixlore.dev>
In-Reply-To: <154357@nixpkgs.nixlore.dev>
References: <154357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154357/commits/c4260c76cf8ffa2dcef8d6d8c97343652c21c59e
X-GitHub-Login: ricochet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kube3d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
index 861fa2eb97ef..a63a10abdb54 100644
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ b/pkgs/applications/networking/cluster/kube3d/default.nix
@@ -50,6 +50,6 @@ buildGoModule rec {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ kuznero jlesquembre ngerstle jk ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
