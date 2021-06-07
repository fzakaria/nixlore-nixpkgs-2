From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/geoipupdate: Add myself to maintainers
Date: Mon, 07 Jun 2021 11:34:35 +0000
Message-ID: <126058.patch.7cf55d1f4edb@nixpkgs.nixlore.dev>
In-Reply-To: <126058@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058/commits/7cf55d1f4edba3e907dcff5958be4dc0bda0897d
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/geoipupdate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
index 5f843979e984..836802e3830a 100644
--- a/nixos/modules/services/misc/geoipupdate.nix
+++ b/nixos/modules/services/misc/geoipupdate.nix
@@ -142,4 +142,6 @@ in
       };
     };
   };
+
+  meta.maintainers = [ lib.maintainers.talyz ];
 }
