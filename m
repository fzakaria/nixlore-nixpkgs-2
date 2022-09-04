From: "cafkafk" <89321978+cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/development/libraries/opencascade-occt_7-4/default.nix
Date: Sun, 04 Sep 2022 19:02:58 +0000
Message-ID: <189762.patch.77d553061957@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762/commits/77d553061957a6286e0d133ddb8eaf9160896578
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unnecessary whitespace

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/opencascade-occt_7-4/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt_7-4/default.nix b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
index 460437ff44f1..7a9fbb400e10 100644
--- a/pkgs/development/libraries/opencascade-occt_7-4/default.nix
+++ b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
@@ -25,5 +25,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ cafkafk ];
     platforms = platforms.all;
   };
-
 }
