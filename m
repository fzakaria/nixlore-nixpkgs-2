From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Update pkgs/applications/video/glaxnimate/default.nix
Date: Mon, 09 Jan 2023 20:53:01 +0000
Message-ID: <209938.patch.6ec38403d50e@nixpkgs.nixlore.dev>
In-Reply-To: <209938@nixpkgs.nixlore.dev>
References: <209938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209938/commits/6ec38403d50ebc7b13a55a9af0795ac99a65585b
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: tricktron <tgagnaux@gmail.com>
---
 pkgs/applications/video/glaxnimate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index a514a309fb1d..c5483c2874f8 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -44,6 +44,5 @@ stdenv.mkDerivation rec {
     description = "Simple vector animation program.";
     license = licenses.gpl3;
     maintainers = with maintainers; [ tobiasBora ];
-    platforms = platforms.linux;
   };
 }
