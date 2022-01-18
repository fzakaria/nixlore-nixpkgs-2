From: "be7a" <bela.stoyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mopidy-ytmusic: add meta.homepage
Date: Tue, 18 Jan 2022 18:51:43 +0000
Message-ID: <155508.patch.91e193ae72fc@nixpkgs.nixlore.dev>
In-Reply-To: <155508@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508/commits/91e193ae72fc2c7959d876dabbf4278dc348775a
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/ytmusic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index ee9159adb355..83ec4f628594 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Mopidy extension for playing music from YouTube Music";
+    homepage = "https://github.com/OzymandiasTheGreat/mopidy-ytmusic";
     license = licenses.asl20;
     maintainers = [ maintainers.nickhu ];
   };
