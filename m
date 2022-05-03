From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Test wkhtml
Date: Tue, 03 May 2022 19:06:38 +0000
Message-ID: <171433.patch.5c60a76a10be@nixpkgs.nixlore.dev>
In-Reply-To: <171433@nixpkgs.nixlore.dev>
References: <171433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171433/commits/5c60a76a10bec19f697f0b00d0745c49ac933480
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wkhtmltopdf-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
index 3c2b446a8e1c..546ca91a30a1 100644
--- a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ nbr ];
-    platforms = [ "x86_64-darwin" ];
+    platforms = [ "x86_64-darwin", "aarch64-darwin" ];
   };
 }
