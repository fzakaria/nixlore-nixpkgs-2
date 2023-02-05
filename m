From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: meta.mainProgram = "mscore"
Date: Sun, 05 Feb 2023 13:43:09 +0000
Message-ID: <214750.patch.cdab1c285072@nixpkgs.nixlore.dev>
In-Reply-To: <214750@nixpkgs.nixlore.dev>
References: <214750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214750/commits/cdab1c28507209332cc064ddfa724e7b418c1ba1
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 531ed8569d5d..97f71a1b48f8 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -60,5 +60,6 @@ mkDerivation rec {
     # Darwin requires CoreMIDI from SDK 11.3, we use the upstream built .dmg
     # file in ./darwin.nix in the meantime.
     platforms = platforms.linux;
+    mainProgram = "mscore";
   };
 }
