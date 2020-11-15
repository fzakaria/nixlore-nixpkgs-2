From: "Max Wilson" <max@maxwilson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add self to utsushi
Date: Sun, 15 Nov 2020 14:48:23 +0000
Message-ID: <103905.patch.0e9a4b9f0ff2@nixpkgs.nixlore.dev>
In-Reply-To: <103905@nixpkgs.nixlore.dev>
References: <103905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103905/commits/0e9a4b9f0ff2fdbe1d3659c9a0024c202070af5b
X-GitHub-Login: mwilsoncoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/utsushi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/utsushi/default.nix b/pkgs/misc/drivers/utsushi/default.nix
index 10b5e570d0fa..20701c5cc4df 100644
--- a/pkgs/misc/drivers/utsushi/default.nix
+++ b/pkgs/misc/drivers/utsushi/default.nix
@@ -146,7 +146,7 @@ in stdenv.mkDerivation rec {
     '';
     homepage = "https://gitlab.com/utsushi/imagescan";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ wucke13 ];
+    maintainers = with maintainers; [ wucke13 maxwilson ];
     platforms = platforms.linux;
   };
 }
