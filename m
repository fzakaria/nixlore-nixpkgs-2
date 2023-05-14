From: "Bryton Hall" <email@bryton.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/koreader/default.nix
Date: Sun, 14 May 2023 21:21:17 +0000
Message-ID: <231925.patch.32e78a7a8275@nixpkgs.nixlore.dev>
In-Reply-To: <231925@nixpkgs.nixlore.dev>
References: <231925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231925/commits/32e78a7a827575639273b757dce10b0ecfd27a2d
X-GitHub-Login: hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index dd7537194274..b24ae5d06ad2 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     description =
       "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = with platforms; intersectLists linux (x86_64 ++ aarch64);
+    platforms = [ "aarch64-linux" "x86_64-linux" ];
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ contrun neonfuz];
   };
