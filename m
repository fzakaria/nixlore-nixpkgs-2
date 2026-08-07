From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] powersploit: fix version date
Date: Fri, 07 Aug 2026 01:27:29 +0000
Message-ID: <550063.patch.e71a742ed24b@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/e71a742ed24b8cc3b7b22b73b6daa0458299b728
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PowerShellMafia/PowerSploit/commit/d943001a7defb5e0d1657085a77a0e78609be58f was made at 2020-08-17
---
 pkgs/by-name/po/powersploit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
index dfd88e9b1d9c..2b2305cd1f55 100644
--- a/pkgs/by-name/po/powersploit/package.nix
+++ b/pkgs/by-name/po/powersploit/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "powersploit";
-  version = "3.0.0-unstable-2020-08-22";
+  version = "3.0.0-unstable-2020-08-17";
 
   src = fetchFromGitHub {
     owner = "PowerShellMafia";
