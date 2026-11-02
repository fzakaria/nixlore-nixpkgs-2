From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddd: add maintainer evanwporter
Date: Mon, 02 Nov 2026 02:12:33 +0000
Message-ID: <582049.patch.7424da32e920@nixpkgs.nixlore.dev>
In-Reply-To: <582049@nixpkgs.nixlore.dev>
References: <582049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582049/commits/7424da32e9206b3c7f5fa0144404cbcb5a50ccf4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102021233.R14CDzgTecxNRqAbQFdsW261OU6jngku5z3SutdCdo8@z>

---
 pkgs/by-name/dd/ddd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index b81cf6ec96632..2e5907c00649e 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -71,7 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/ddd";
     license = lib.licenses.gpl3Only;
     mainProgram = "ddd";
-    maintainers = with lib.maintainers; [ emilytrau ];
+    maintainers = with lib.maintainers; [
+      emilytrau
+      evanwporter
+    ];
     platforms = lib.platforms.unix;
   };
 })
