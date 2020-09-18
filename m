From: "Zach Coyle" <zach.coyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weather: enable on darwin
Date: Fri, 18 Sep 2020 03:38:07 +0000
Message-ID: <98195.patch.b06070c2bb4b@nixpkgs.nixlore.dev>
In-Reply-To: <98195@nixpkgs.nixlore.dev>
References: <98195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98195/commits/b06070c2bb4bdb59b3439eb65b020b2e92b7916f
X-GitHub-Login: zachcoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/weather/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/weather/default.nix b/pkgs/applications/misc/weather/default.nix
index f44b5f1f56a3..fdfed065321f 100644
--- a/pkgs/applications/misc/weather/default.nix
+++ b/pkgs/applications/misc/weather/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
         description = "Quick access to current weather conditions and forecasts";
         license = licenses.isc;
         maintainers = [ maintainers.matthiasbeyer ];
-        platforms = platforms.linux; # my only platform
+        platforms = platforms.linux ++ platforms.darwin;
     };
 }
