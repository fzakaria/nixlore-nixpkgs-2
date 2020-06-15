From: "Thomas Friese" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
Date: Mon, 15 Jun 2020 09:59:21 +0000
Message-ID: <90461.patch.66bafd1ceefb@nixpkgs.nixlore.dev>
In-Reply-To: <90461@nixpkgs.nixlore.dev>
References: <90461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90461/commits/66bafd1ceefb1301938935a183d19190fb266469
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philipp Mildenberger <philipp.mildenberger@student.uibk.ac.at>
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 78e63e2d3eb3..0ca556a16ef9 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -2,7 +2,7 @@
 
 bitwig-studio1.overrideAttrs (oldAttrs: rec {
   name = "bitwig-studio-${version}";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
