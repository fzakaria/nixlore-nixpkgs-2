From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] removing whitespace introduced unexpected regression
Date: Sun, 04 Sep 2022 19:02:59 +0000
Message-ID: <189762.patch.9dfc66ae29d8@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762/commits/9dfc66ae29d87790436decee88383188b290b621
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencascade-occt_7-4/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/opencascade-occt_7-4/default.nix b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
index 7a9fbb400e10..460437ff44f1 100644
--- a/pkgs/development/libraries/opencascade-occt_7-4/default.nix
+++ b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
@@ -25,4 +25,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ cafkafk ];
     platforms = platforms.all;
   };
+
 }
