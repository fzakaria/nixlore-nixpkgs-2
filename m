From: "Luiz Ferraz" <luiz@lferraz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] turso-cli: remove nix from version tag
Date: Wed, 27 Sep 2023 10:15:20 +0000
Message-ID: <257627.patch.f5482b995383@nixpkgs.nixlore.dev>
In-Reply-To: <257627@nixpkgs.nixlore.dev>
References: <257627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627/commits/f5482b99538340e9674b180a929487ec1e640d42
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/turso-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
index 37925d153899..650429c38fc5 100644
--- a/pkgs/development/tools/turso-cli/default.nix
+++ b/pkgs/development/tools/turso-cli/default.nix
@@ -20,7 +20,7 @@ buildGo121Module rec {
   tags = ["prod"];
   # Include version for `turso --version` reporting
   preBuild = ''
-    echo "v${version} (nix build)" > internal/cmd/version.txt
+    echo "v${version}" > internal/cmd/version.txt
   '';
 
   # Test_setDatabasesCache fails due to /homeless-shelter: read-only file system error.
