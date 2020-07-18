From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] vivado: don't inherit ncurses5
Date: Sat, 18 Jul 2020 18:58:06 +0000
Message-ID: <93436.patch.cb4b3b1c821f@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/cb4b3b1c821f4fd222fd1166cbd00abdfcd5e9d6
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/vivado/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index d077e1b03198..a8d21489cbfb 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -34,8 +34,6 @@ stdenv.mkDerivation rec {
     coreutils
   ];
 
-  inherit ncurses5;
-
   # requireFile prevents rehashing each time, which saves time during
   # rebuilds.
   src = requireFile rec {
