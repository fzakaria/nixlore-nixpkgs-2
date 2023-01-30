From: "puzzlewolf" <mail@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grandorgue: update metadata
Date: Mon, 30 Jan 2023 13:57:47 +0000
Message-ID: <213586.patch.e97611952125@nixpkgs.nixlore.dev>
In-Reply-To: <213586@nixpkgs.nixlore.dev>
References: <213586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213586/commits/e976119521258b4c6995d692ba22bd94912c43a4
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The old homepage states that the project has moved to
  https://github.com/GrandOrgue/grandorgue.

- The project has updated its license to GPLv2-or-later
  (see https://github.com/GrandOrgue/grandorgue/pull/718).
---
 pkgs/applications/audio/grandorgue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/grandorgue/default.nix b/pkgs/applications/audio/grandorgue/default.nix
index fc052754a1b6..0bbe0b1f0da5 100644
--- a/pkgs/applications/audio/grandorgue/default.nix
+++ b/pkgs/applications/audio/grandorgue/default.nix
@@ -49,8 +49,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Virtual Pipe Organ Software";
-    homepage = "https://sourceforge.net/projects/ourorgan";
-    license = lib.licenses.gpl2;
+    homepage = "https://github.com/GrandOrgue/grandorgue";
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.puzzlewolf ];
   };
