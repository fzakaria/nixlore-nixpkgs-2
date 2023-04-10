From: "Remy D. Farley" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/i2pd: add N4CH723HR3R and one-d-wide as maintainers
Date: Mon, 10 Apr 2023 17:07:35 +0000
Message-ID: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601/commits/42ddd277fbe4848bc145d539acbc0caa18c9b46c
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 8f327c1952ad..611662fbfb96 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -548,4 +548,11 @@ in
         };
       };
     };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      N4CH723HR3R
+      one-d-wide
+    ];
+  };
 }
