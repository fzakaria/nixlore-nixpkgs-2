From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] perlPackages.TextFormat: update homepage
Date: Thu, 12 Jan 2023 12:30:58 +0000
Message-ID: <210346.patch.2725cc59a63f@nixpkgs.nixlore.dev>
In-Reply-To: <210346@nixpkgs.nixlore.dev>
References: <210346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210346/commits/2725cc59a63f1aa131f2e5e790b8c11f90433936
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 624eacbd26f1..afa7d0190e3d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25137,7 +25137,7 @@ let
     };
     meta = {
       description = "Various subroutines to format text";
-      homepage = "https://www.shlomifish.org/open-source/projects/Text-Format";
+      homepage = "https://github.com/shlomif/perl-Module-Format";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = with maintainers; [ bcdarwin ];
     };
