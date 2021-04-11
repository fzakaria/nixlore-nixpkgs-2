From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kbd: add myself as maintainer
Date: Sun, 11 Apr 2021 01:52:17 +0000
Message-ID: <119096.patch.77c103298c81@nixpkgs.nixlore.dev>
In-Reply-To: <119096@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096/commits/77c103298c813166e9b6d631e66173ee86e838c1
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kbd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
index 20e46b743ec8..467de4b029a9 100644
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation rec {
     description = "Linux keyboard tools and keyboard maps";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ davidak ];
   };
 }
