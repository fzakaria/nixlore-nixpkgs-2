From: "Josh Toft" <joshtoft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lefthook: add mainProgram name
Date: Sat, 05 Aug 2023 17:39:40 +0000
Message-ID: <247360.patch.2ee1089884f6@nixpkgs.nixlore.dev>
In-Reply-To: <247360@nixpkgs.nixlore.dev>
References: <247360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247360/commits/2ee1089884f6301a8fe787a6ff3329749b4d39d4
X-GitHub-Login: seryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/lefthook/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/lefthook/default.nix b/pkgs/applications/version-management/lefthook/default.nix
index e4e9010f64e2..6d91b00baab1 100644
--- a/pkgs/applications/version-management/lefthook/default.nix
+++ b/pkgs/applications/version-management/lefthook/default.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
     homepage = "https://github.com/evilmartians/lefthook";
     changelog = "https://github.com/evilmartians/lefthook/raw/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
+    mainProgram = "lefthook";
     maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
