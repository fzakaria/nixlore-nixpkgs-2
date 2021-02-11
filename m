From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emplace: change meta.license to agpl3Plus
Date: Thu, 11 Feb 2021 15:23:24 +0000
Message-ID: <112787.patch.07ee183c7f8f@nixpkgs.nixlore.dev>
In-Reply-To: <112787@nixpkgs.nixlore.dev>
References: <112787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112787/commits/07ee183c7f8fd37cbceedc9cdaba5e37b5e91559
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from https://github.com/tversteeg/emplace/blob/master/Cargo.toml#L9.

Suggested-by: Robot Robert <r-rmcgibbo@users.noreply.github.com>
---
 pkgs/tools/package-management/emplace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/emplace/default.nix b/pkgs/tools/package-management/emplace/default.nix
index f68e2401b0b2..e5da9a1d7b42 100644
--- a/pkgs/tools/package-management/emplace/default.nix
+++ b/pkgs/tools/package-management/emplace/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Mirror installed software on multiple machines";
     homepage = "https://github.com/tversteeg/emplace";
-    license = licenses.agpl3;
+    license = licenses.agpl3Plus;
     maintainers = with maintainers; [ Br1ght0ne ];
   };
 }
