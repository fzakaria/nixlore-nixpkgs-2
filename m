From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snowflake: add yayayayaka to maintainers
Date: Wed, 13 Sep 2023 12:26:37 +0000
Message-ID: <254940.patch.b37ebf251309@nixpkgs.nixlore.dev>
In-Reply-To: <254940@nixpkgs.nixlore.dev>
References: <254940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254940/commits/b37ebf251309e17a691a97bd0e7340b96ae0e050
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/snowflake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
index f918363dc8b7..f51a6be9914d 100644
--- a/pkgs/tools/networking/snowflake/default.nix
+++ b/pkgs/tools/networking/snowflake/default.nix
@@ -19,7 +19,7 @@ buildGoModule rec {
     description = "System to defeat internet censorship";
     homepage = "https://snowflake.torproject.org/";
     changelog = "https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/-/raw/v${version}/ChangeLog";
-    maintainers = with maintainers; [ lourkeur ];
+    maintainers = with maintainers; [ lourkeur yayayayaka ];
     license = licenses.bsd3;
   };
 }
