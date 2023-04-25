From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpris-scrobbler: add ListenBrainz to the desc.
Date: Tue, 25 Apr 2023 06:20:50 +0000
Message-ID: <228089.patch.71caaca6f3c1@nixpkgs.nixlore.dev>
In-Reply-To: <228089@nixpkgs.nixlore.dev>
References: <228089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228089/commits/71caaca6f3c1d0eca6391ed6b389255714bc1907
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project’s online manpage (https://www.mankier.com/1/mpris-scrobbler)
mentions ListenBrainz before the other services.
---
 pkgs/tools/audio/mpris-scrobbler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/mpris-scrobbler/default.nix b/pkgs/tools/audio/mpris-scrobbler/default.nix
index ba80aa6ad0e3..a5e7b2483305 100644
--- a/pkgs/tools/audio/mpris-scrobbler/default.nix
+++ b/pkgs/tools/audio/mpris-scrobbler/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "Minimalistic scrobbler for libre.fm & last.fm";
+    description = "Minimalistic scrobbler for ListenBrainz, libre.fm, & last.fm";
     homepage = "https://github.com/mariusor/mpris-scrobbler";
     license = licenses.mit;
     maintainers = with maintainers; [ emantor ];
