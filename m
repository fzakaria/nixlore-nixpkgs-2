From: "Eliza" <4576666+elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mujmap: change license to gpl3Plus
Date: Thu, 12 May 2022 02:32:15 +0000
Message-ID: <172648.patch.41cd3ebb8bef@nixpkgs.nixlore.dev>
In-Reply-To: <172648@nixpkgs.nixlore.dev>
References: <172648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172648/commits/41cd3ebb8befaf8201f98fb8b1c7a846bc61443a
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/applications/networking/mujmap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mujmap/default.nix b/pkgs/applications/networking/mujmap/default.nix
index 1b888918f15a..b87bde522681 100644
--- a/pkgs/applications/networking/mujmap/default.nix
+++ b/pkgs/applications/networking/mujmap/default.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Bridge for synchronizing email and tags between JMAP and notmuch";
     homepage = "https://github.com/elizagamedev/mujmap/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ elizagamedev ];
     mainProgram = "mujmap";
   };
