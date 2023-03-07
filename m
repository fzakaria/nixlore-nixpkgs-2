From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillong: add meta.mainProgram
Date: Tue, 07 Mar 2023 10:09:33 +0000
Message-ID: <219962.patch.705ee06f10d5@nixpkgs.nixlore.dev>
In-Reply-To: <219962@nixpkgs.nixlore.dev>
References: <219962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219962/commits/705ee06f10d55a7b1f61b859be81a47b583df033
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/dillong/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/dillong/default.nix b/pkgs/applications/networking/browsers/dillong/default.nix
index 41c72fddef4c..365b1119f96b 100644
--- a/pkgs/applications/networking/browsers/dillong/default.nix
+++ b/pkgs/applications/networking/browsers/dillong/default.nix
@@ -53,5 +53,6 @@ stdenv.mkDerivation {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ fgaz ];
+    mainProgram = "dillo";
   };
 }
