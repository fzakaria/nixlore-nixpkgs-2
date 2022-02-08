From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] attempt to edit the all-packages.nix file
Date: Tue, 08 Feb 2022 18:33:26 +0000
Message-ID: <158681.patch.4d00b721caed@nixpkgs.nixlore.dev>
In-Reply-To: <158681@nixpkgs.nixlore.dev>
References: <158681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158681/commits/4d00b721caed4103de798d3075e279ea742d4517
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the call to glibmm in easyeffects.

(cherry picked from commit 01e6fa07261ba74fc0a47b93cacb2d692796cf39)
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1fdfd2553c2..7844fb901d94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21165,9 +21165,7 @@ with pkgs;
 
   libpulseaudio = libpulseaudio-vanilla;
 
-  easyeffects = callPackage ../applications/audio/easyeffects {
-    glibmm = glibmm_2_68;
-  };
+  easyeffects = callPackage ../applications/audio/easyeffects { };
 
   pulseeffects-legacy = callPackage ../applications/audio/pulseeffects-legacy {
     boost = boost172;
