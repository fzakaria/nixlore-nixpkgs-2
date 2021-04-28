From: "udf" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tdesktop: 2.7.3 -> 2.7.4
Date: Wed, 28 Apr 2021 09:05:08 +0000
Message-ID: <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
In-Reply-To: <120994@nixpkgs.nixlore.dev>
References: <120994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120994/commits/8aabd8e0d59d1b186bd84f10166a603687c32f86
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/tdesktop/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index d0eb5ed6ce7e..372c00196a2d 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -27,12 +27,12 @@ let
 
 in mkDerivation rec {
   pname = "telegram-desktop";
-  version = "2.7.3";
+  version = "2.7.4";
 
   # Telegram-Desktop with submodules
   src = fetchurl {
     url = "https://github.com/telegramdesktop/tdesktop/releases/download/v${version}/tdesktop-${version}-full.tar.gz";
-    sha256 = "1mrzdv432hm5c2hh6l7v5zqviqa8xymd3c4jvrdwgpxsj1l9ph68";
+    sha256 = "1cigqvxa8lp79y7sp2w2izmmikxaxzrq9bh5ns3cy16z985nyllp";
   };
 
   postPatch = ''
