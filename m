From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] koreader: mark meta.sourceProvenance
Date: Mon, 30 May 2022 17:40:40 +0000
Message-ID: <175500.patch.da1cae8c3f38@nixpkgs.nixlore.dev>
In-Reply-To: <175500@nixpkgs.nixlore.dev>
References: <175500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175500/commits/da1cae8c3f38e93a4057d4d557c04d0a6a97055f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 0a082cce3274..255f944be00d 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -58,6 +58,7 @@ in stdenv.mkDerivation rec {
       "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
     platforms = intersectLists platforms.x86_64 platforms.linux;
     license = licenses.agpl3Only;
+    sourceProvenance = with lib.source-types; [ binaryNativeCode ];
     maintainers = with maintainers; [ contrun neonfuz];
   };
 }
