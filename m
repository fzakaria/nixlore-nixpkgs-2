From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.trakt: fix documented license
Date: Tue, 27 Jun 2023 12:29:20 +0000
Message-ID: <240113.patch.aa9fd6163ce1@nixpkgs.nixlore.dev>
In-Reply-To: <240113@nixpkgs.nixlore.dev>
References: <240113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240113/commits/aa9fd6163ce1c3560b87019eec558028fdc0c5a3
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/trakt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/trakt/default.nix b/pkgs/development/coq-modules/trakt/default.nix
index 1718b3a8413a..e08d7b8d50ca 100644
--- a/pkgs/development/coq-modules/trakt/default.nix
+++ b/pkgs/development/coq-modules/trakt/default.nix
@@ -21,7 +21,7 @@ mkCoqDerivation {
   meta = with lib; {
     description = "A generic goal preprocessing tool for proof automation tactics in Coq";
     maintainers = with maintainers; [ siraben ];
-    license = licenses.cecill-b;
+    license = licenses.lgpl3Plus;
     platforms = platforms.unix;
   };
 }
