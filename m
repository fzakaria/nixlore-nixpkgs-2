From: "Frank Lanitz" <fl@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: Enable support for darwin
Date: Sat, 02 Sep 2023 07:57:29 +0000
Message-ID: <252897.patch.cabb92314a61@nixpkgs.nixlore.dev>
In-Reply-To: <252897@nixpkgs.nixlore.dev>
References: <252897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252897/commits/cabb92314a618f3953d2e0e66e5249ff921deead
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/homebank/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
index 6fad7082ec752..88091fa4b0359 100644
--- a/pkgs/applications/office/homebank/default.nix
+++ b/pkgs/applications/office/homebank/default.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation rec {
     homepage = "http://homebank.free.fr/";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ pSub ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
