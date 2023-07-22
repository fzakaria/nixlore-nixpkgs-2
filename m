From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: remove app.partner.nixos
Date: Sat, 22 Jul 2023 10:39:21 +0000
Message-ID: <244811.patch.cc2c70845847@nixpkgs.nixlore.dev>
In-Reply-To: <244811@nixpkgs.nixlore.dev>
References: <244811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244811/commits/cc2c708458470f04142236592e0782acaf5695a5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff526a06996790006ef870af661e6e43a5ac7c49)
---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index b2a954e9b1c8..62f525a76959 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -187,7 +187,6 @@ let
       # These values are exposed through telemetry
       "app.distributor" = "nixos";
       "app.distributor.channel" = "nixpkgs";
-      "app.partner.nixos" = "nixos";
     };
   });
 
