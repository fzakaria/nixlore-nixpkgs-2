From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stuffbin: init at 1.1.0
Date: Tue, 07 Jul 2020 06:20:43 +0000
Message-ID: <92550.patch.bef599f0db71@nixpkgs.nixlore.dev>
In-Reply-To: <92550@nixpkgs.nixlore.dev>
References: <92550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92550/commits/bef599f0db713a4a796ce562e90c41652f1ce972
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stuffbin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/stuffbin/default.nix b/pkgs/development/tools/stuffbin/default.nix
index c42cbae77ca1..15c4b630b975 100644
--- a/pkgs/development/tools/stuffbin/default.nix
+++ b/pkgs/development/tools/stuffbin/default.nix
@@ -20,6 +20,5 @@ buildGoModule rec {
     description = "Compress and embed static files and assets into Go binaries and access them with a virtual file system in production";
     maintainers = with maintainers; [ RaghavSood ];
     license = licenses.mit;
-    platforms = platforms.all;
   };
 }
