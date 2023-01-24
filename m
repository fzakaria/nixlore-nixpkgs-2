From: "Alexander Sieg" <alexander.sieg@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibata-extra-cursors: mark as broken
Date: Tue, 24 Jan 2023 17:14:24 +0000
Message-ID: <212461.patch.61eba16e9a8b@nixpkgs.nixlore.dev>
In-Reply-To: <212461@nixpkgs.nixlore.dev>
References: <212461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212461/commits/61eba16e9a8bec2702ec2d4a39eb30a3e741a22e
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Project is unable to be build with clickgen version 2.x and upstream
archived it on Nov 9, 2022.
---
 pkgs/data/icons/bibata-cursors/extra.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/icons/bibata-cursors/extra.nix b/pkgs/data/icons/bibata-cursors/extra.nix
index 15a746eabffb..ed9a70a6d321 100644
--- a/pkgs/data/icons/bibata-cursors/extra.nix
+++ b/pkgs/data/icons/bibata-cursors/extra.nix
@@ -50,5 +50,7 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ dtzWill AdsonCicilioti ];
+    # unmaintained as of Nov 9, 2022. unable to be build with clickgen version 2.x
+    broken = true;
   };
 }
