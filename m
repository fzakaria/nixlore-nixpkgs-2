From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smlpkg: add platforms
Date: Sat, 09 Jul 2022 17:11:47 +0000
Message-ID: <180876.patch.7ca3b1a2fce2@nixpkgs.nixlore.dev>
In-Reply-To: <180876@nixpkgs.nixlore.dev>
References: <180876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180876/commits/7ca3b1a2fce2547367c7487836016a79ae51324a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/smlpkg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/smlpkg/default.nix b/pkgs/tools/package-management/smlpkg/default.nix
index f3f7750f1bdd..b92ced4842a0 100644
--- a/pkgs/tools/package-management/smlpkg/default.nix
+++ b/pkgs/tools/package-management/smlpkg/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
     description = "Generic package manager for Standard ML libraries and programs";
     homepage = "https://github.com/diku-dk/smlpkg";
     license = licenses.mit;
+    platforms = mlton.meta.platforms;
     maintainers = with maintainers; [ athas ];
   };
 }
