From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed unused argument (mongoose)
Date: Thu, 22 Apr 2021 22:00:03 +0000
Message-ID: <120273.patch.41f7a1fdb02d@nixpkgs.nixlore.dev>
In-Reply-To: <120273@nixpkgs.nixlore.dev>
References: <120273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120273/commits/41f7a1fdb02d2d838096742e5870609f15474caa
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/mympd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/mympd/default.nix b/pkgs/applications/audio/mympd/default.nix
index ba9e537f5ceb..03d0556326a7 100644
--- a/pkgs/applications/audio/mympd/default.nix
+++ b/pkgs/applications/audio/mympd/default.nix
@@ -8,7 +8,6 @@
 , lua5_3
 , libid3tag
 , flac
-, mongoose
 , pcre
 }:
 
