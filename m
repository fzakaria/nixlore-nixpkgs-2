From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weather: enable on all Unix platforms
Date: Tue, 22 Sep 2020 05:47:31 +0000
Message-ID: <98442.patch.e05feccc4680@nixpkgs.nixlore.dev>
In-Reply-To: <98442@nixpkgs.nixlore.dev>
References: <98442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98442/commits/e05feccc46802d5ccc2ebc54fee18b29446fbce3
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/weather/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/weather/default.nix b/pkgs/applications/misc/weather/default.nix
index 454831a391d1..7894bc2f5e4c 100644
--- a/pkgs/applications/misc/weather/default.nix
+++ b/pkgs/applications/misc/weather/default.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
     description = "Quick access to current weather conditions and forecasts";
     license = licenses.isc;
     maintainers = [ maintainers.matthiasbeyer ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
   };
 }
