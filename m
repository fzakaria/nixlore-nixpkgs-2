From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixed whitespace issue as suggested
Date: Sun, 04 Sep 2022 19:03:01 +0000
Message-ID: <189762.patch.7d960f1a3770@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762/commits/7d960f1a3770acec16883701850ce7f3c0dc5fbe
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencascade-occt/7.4.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt/7.4.nix b/pkgs/development/libraries/opencascade-occt/7.4.nix
index 460437ff44f1..7a9fbb400e10 100644
--- a/pkgs/development/libraries/opencascade-occt/7.4.nix
+++ b/pkgs/development/libraries/opencascade-occt/7.4.nix
@@ -25,5 +25,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ cafkafk ];
     platforms = platforms.all;
   };
-
 }
