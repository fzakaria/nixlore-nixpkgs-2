From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuigreet: add main-program
Date: Sun, 06 Aug 2023 20:50:56 +0000
Message-ID: <247576.patch.9cf67bcb599c@nixpkgs.nixlore.dev>
In-Reply-To: <247576@nixpkgs.nixlore.dev>
References: <247576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247576/commits/9cf67bcb599ccbac5a0194e59cc674430ea4c911
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/greetd/tuigreet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/display-managers/greetd/tuigreet.nix b/pkgs/applications/display-managers/greetd/tuigreet.nix
index 8660c4a1a49c..2a6a4c6ef782 100644
--- a/pkgs/applications/display-managers/greetd/tuigreet.nix
+++ b/pkgs/applications/display-managers/greetd/tuigreet.nix
@@ -22,5 +22,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ luc65r ivar ];
     platforms = platforms.linux;
+    mainProgram = "tuigreet";
   };
 }
