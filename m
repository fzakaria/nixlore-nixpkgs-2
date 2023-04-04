From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "bind: remove hard-coded `allow-query` config setting"
Date: Tue, 04 Apr 2023 21:35:28 +0000
Message-ID: <224712.patch.53c20eae380f@nixpkgs.nixlore.dev>
In-Reply-To: <224712@nixpkgs.nixlore.dev>
References: <224712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224712/commits/53c20eae380f5fbb820ddd67ad30feab6deca2d4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 05e8632e3125..f963e341546c 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -87,6 +87,7 @@ let
                      };
                    ''
                 }
+                allow-query { any; };
                 ${extraConfig}
               };
             '')
