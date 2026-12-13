From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdupes: add ameer to maintainers
Date: Sun, 13 Dec 2026 04:58:06 +0000
Message-ID: <601684.patch.00fc1e63f4de@nixpkgs.nixlore.dev>
In-Reply-To: <601684@nixpkgs.nixlore.dev>
References: <601684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601684/commits/00fc1e63f4de5f3e912c42871d8d204733b8b103
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdupes/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fd/fdupes/package.nix b/pkgs/by-name/fd/fdupes/package.nix
index 1670297ca335..c7cdb3bc63ef 100644
--- a/pkgs/by-name/fd/fdupes/package.nix
+++ b/pkgs/by-name/fd/fdupes/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/adrianlopezroche/fdupes";
     license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ameer ];
     platforms = lib.platforms.all;
     mainProgram = "fdupes";
   };
