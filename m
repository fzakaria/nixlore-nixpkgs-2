From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koreader: license update agpl3 -> agpl3Only
Date: Wed, 30 Dec 2020 21:37:35 +0000
Message-ID: <107994.patch.0d3e387ff354@nixpkgs.nixlore.dev>
In-Reply-To: <107994@nixpkgs.nixlore.dev>
References: <107994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107994/commits/0d3e387ff35498284ac70a4330e96cea5929ff7d
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agpl3 license is now deprecated in nixpkgs. Upstream license does not
indicate that future versions of agpl apply.
---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index e870986a50aa..54d6a66fc088 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -46,7 +46,7 @@ in stdenv.mkDerivation rec {
     description =
       "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
     platforms = intersectLists platforms.x86_64 platforms.linux;
-    license = licenses.agpl3;
+    license = licenses.agpl3Only;
     maintainers = with maintainers; [ contrun neonfuz];
   };
 }
