From: "Evan Petousis" <evan@petousis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ifakelocation: add line ending
Date: Mon, 01 Aug 2022 07:48:21 +0000
Message-ID: <184490.patch.a4780af6645f@nixpkgs.nixlore.dev>
In-Reply-To: <184490@nixpkgs.nixlore.dev>
References: <184490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184490/commits/a4780af6645f6be4ec7423492040e09ba37aa3e0
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ifakelocation/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ifakelocation/default.nix b/pkgs/tools/misc/ifakelocation/default.nix
index 6c5ab02d0ef3..25e83cb0b212 100644
--- a/pkgs/tools/misc/ifakelocation/default.nix
+++ b/pkgs/tools/misc/ifakelocation/default.nix
@@ -45,4 +45,4 @@ buildDotnetModule rec {
     maintainers = with maintainers; [ epetousis ];
     platforms = platforms.linux ++ platforms.darwin;
   };
-}
\ No newline at end of file
+}
