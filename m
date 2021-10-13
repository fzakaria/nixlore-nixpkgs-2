From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] patchutils: add artturin to maintainers
Date: Wed, 13 Oct 2021 20:32:28 +0000
Message-ID: <141567.patch.0db6ad7fc172@nixpkgs.nixlore.dev>
In-Reply-To: <141567@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567/commits/0db6ad7fc172621ba0b480963a63d88852bba2f0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index 04825cbae382..923dd06d1826 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation rec {
     homepage = "http://cyberelk.net/tim/software/patchutils";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
+    maintainers = with maintainers; [ artturin ];
   };
 }
