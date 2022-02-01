From: "Kristoffer Dalby" <kradalby@kradalby.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: Add kradalby as maintainer
Date: Tue, 01 Feb 2022 08:32:13 +0000
Message-ID: <157659.patch.3543d229c573@nixpkgs.nixlore.dev>
In-Reply-To: <157659@nixpkgs.nixlore.dev>
References: <157659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157659/commits/3543d229c573bdc18def59eb1b0751481b2c3e33
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/headscale/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
index 8057b56e9f39..68fba06affcc 100644
--- a/pkgs/servers/headscale/default.nix
+++ b/pkgs/servers/headscale/default.nix
@@ -44,6 +44,6 @@ buildGoModule rec {
       Headscale implements this coordination server.
     '';
     license = licenses.bsd3;
-    maintainers = with maintainers; [ nkje jk ];
+    maintainers = with maintainers; [ nkje jk kradalby ];
   };
 }
