From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Apply syntax improvement suggestion
Date: Thu, 26 Jan 2023 21:39:44 +0000
Message-ID: <212843.patch.bea3f3f9b42a@nixpkgs.nixlore.dev>
In-Reply-To: <212843@nixpkgs.nixlore.dev>
References: <212843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212843/commits/bea3f3f9b42a285bb13ff17ba4f4924922d592d5
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Colin Arnott <github@urandom.co.uk>
---
 pkgs/misc/drivers/epson-201202w/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index 388f2f79e035..7a3b1d877ad9 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -73,6 +73,6 @@ in
       '';
       license = with licenses; [ lgpl21 epson ];
       platforms = platforms.linux;
-      maintainers = [ maintainers.nphilou ];
+      maintainers = with maintainers; [ nphilou ];
     };
   }
