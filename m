From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sonic-server: add anthonyroussel to maintainers
Date: Tue, 10 Oct 2023 14:16:18 +0000
Message-ID: <260230.patch.c66b09f77da6@nixpkgs.nixlore.dev>
In-Reply-To: <260230@nixpkgs.nixlore.dev>
References: <260230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260230/commits/c66b09f77da62f5fe1dbbecdc4b1e230cc2d1de6
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/sonic-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
index f5310d7e7f40..81d56fcf0340 100644
--- a/pkgs/servers/search/sonic-server/default.nix
+++ b/pkgs/servers/search/sonic-server/default.nix
@@ -57,6 +57,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mpl20;
     platforms = platforms.unix;
     mainProgram = "sonic";
-    maintainers = with maintainers; [ pleshevskiy ];
+    maintainers = with maintainers; [ pleshevskiy anthonyroussel ];
   };
 }
