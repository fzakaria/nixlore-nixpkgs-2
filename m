From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t: set as `broken`
Date: Wed, 04 Jan 2023 14:49:18 +0000
Message-ID: <209044.patch.db2ad99483fd@nixpkgs.nixlore.dev>
In-Reply-To: <209044@nixpkgs.nixlore.dev>
References: <209044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209044/commits/db2ad99483fdf29a8095479dbfa49c03176a1269
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/t/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/t/default.nix b/pkgs/tools/misc/t/default.nix
index dd0eda67ce55..3f0edd81d702 100644
--- a/pkgs/tools/misc/t/default.nix
+++ b/pkgs/tools/misc/t/default.nix
@@ -13,5 +13,6 @@ bundlerApp {
     license     = licenses.asl20;
     maintainers = with maintainers; [ offline manveru nicknovitski ];
     platforms   = platforms.unix;
+    broken      = true;
   };
 }
