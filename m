From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/pkgs-lib/formats.nix
Date: Mon, 03 May 2021 19:16:24 +0000
Message-ID: <121613.patch.b1c0af02e3e8@nixpkgs.nixlore.dev>
In-Reply-To: <121613@nixpkgs.nixlore.dev>
References: <121613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613/commits/b1c0af02e3e8f5756d9988eaf685966eb7a3ec99
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 1c3d664a64a5..4b6982f387d0 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -81,7 +81,7 @@ rec {
       iniAtom =
         if listsAsDuplicateKeys then
           coercedTo singleIniAtom lib.singleton (listOf singleIniAtom) // {
-            description = singleIniAtom.description + " or a list of them";
+            description = singleIniAtom.description + " or a list of them for duplicate keys";
           }
         else if listToValue != null then
           coercedTo singleIniAtom lib.singleton (nonEmptyListOf singleIniAtom) // {
