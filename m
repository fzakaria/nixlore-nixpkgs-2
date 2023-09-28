From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pat: add maintainer sarcasticadmin
Date: Thu, 28 Sep 2023 22:27:44 +0000
Message-ID: <257921.patch.f72c9d488b76@nixpkgs.nixlore.dev>
In-Reply-To: <257921@nixpkgs.nixlore.dev>
References: <257921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257921/commits/f72c9d488b76ce2d0b62dcd9c14e96eddcf5d332
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/pat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/pat/default.nix b/pkgs/applications/radio/pat/default.nix
index 96211d33e691..991df60b24bc 100644
--- a/pkgs/applications/radio/pat/default.nix
+++ b/pkgs/applications/radio/pat/default.nix
@@ -39,7 +39,7 @@ buildGoModule rec {
     description = "Pat is a cross platform Winlink client written in Go.";
     homepage = "https://getpat.io/";
     license = licenses.mit;
-    maintainers = with maintainers; [ dotemup ];
+    maintainers = with maintainers; [ dotemup sarcasticadmin ];
     platforms = platforms.unix;
   };
 }
