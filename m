From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] exiftool: add anthonyroussel to maintainers
Date: Sat, 08 Oct 2022 12:06:30 +0000
Message-ID: <195084.patch.fae44cebb0a8@nixpkgs.nixlore.dev>
In-Reply-To: <195084@nixpkgs.nixlore.dev>
References: <195084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195084/commits/fae44cebb0a8ad4c03dfdf2bed975e46358a8881
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ce87f6f8698b..6e92eecf8375 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12531,7 +12531,7 @@ let
       homepage = "https://exiftool.org/";
 
       license = with lib.licenses; [ gpl1Plus /* or */ artistic2 ];
-      maintainers = [ maintainers.kiloreux ];
+      maintainers = with maintainers; [ kiloreux anthonyroussel ];
       mainProgram = "exiftool";
     };
   };
