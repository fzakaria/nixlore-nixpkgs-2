From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: update platforms list to include aarch64-darwin
Date: Wed, 28 Sep 2022 19:47:55 +0000
Message-ID: <193387.patch.cce4fdbcfd77@nixpkgs.nixlore.dev>
In-Reply-To: <193387@nixpkgs.nixlore.dev>
References: <193387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193387/commits/cce4fdbcfd7726231b750bc01e88bd0e7463f73c
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index a65cd60af88f..5f8074cbdaff 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -108,6 +108,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/timberio/vector";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ thoughtpolice happysalada ];
-    platforms = with platforms; linux;
+    platforms = [ "aarch64-linux" "x86_64-linux" "aarch64-darwin" ];
   };
 }
