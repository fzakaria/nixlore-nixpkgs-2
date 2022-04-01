From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <s@muel.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg{,1}: add meta.mainProgram
Date: Fri, 01 Apr 2022 12:08:31 +0000
Message-ID: <166810.patch.146d5179f2f9@nixpkgs.nixlore.dev>
In-Reply-To: <166810@nixpkgs.nixlore.dev>
References: <166810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166810/commits/146d5179f2f94f3fc1a80b3fe97d449d4b7f4032
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/1.nix  | 1 +
 pkgs/tools/security/gnupg/23.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/tools/security/gnupg/1.nix b/pkgs/tools/security/gnupg/1.nix
index 8fc5dce7ba04..b7bc395cc0a7 100644
--- a/pkgs/tools/security/gnupg/1.nix
+++ b/pkgs/tools/security/gnupg/1.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation rec {
       available.
     '';
     platforms = platforms.all;
+    mainProgram = "gpg";
   };
 }
diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
index e80804cd002f..d9ad2d0a276f 100644
--- a/pkgs/tools/security/gnupg/23.nix
+++ b/pkgs/tools/security/gnupg/23.nix
@@ -93,5 +93,6 @@ stdenv.mkDerivation rec {
     '';
     maintainers = with maintainers; [ fpletz vrthra ];
     platforms = platforms.all;
+    mainProgram = "gpg";
   };
 }
