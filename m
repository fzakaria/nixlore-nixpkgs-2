From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] fix exposeInsecureRPC2mount rtorrent group
Date: Thu, 16 Feb 2023 23:04:00 +0000
Message-ID: <216713.patch.7c1315628b7a@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713/commits/7c1315628b7a93652583e373a40035ede8a0046b
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index e6ee43113a03..cce701fef497 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -295,7 +295,7 @@ in {
           '';
         };
 
-        services.rtorrent.rpcGroup = "nginx";
+        services.rtorrent.group = "nginx";
       })
     ]))
   ]);
