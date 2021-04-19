From: "seb314" <sebastian.bachem@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] add link to github issue re gpl3{Only,Plus}
Date: Mon, 19 Apr 2021 20:26:32 +0000
Message-ID: <119895.patch.1331ee3fae79@nixpkgs.nixlore.dev>
In-Reply-To: <119895@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895/commits/1331ee3fae7930840714173a3bdec79a528ec54b
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/matrix-commander/default.nix   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
index 0050714db8b6..16255a277e90 100644
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
     homepage = "https://github.com/8go/matrix-commander";
+    # currently unknown if gpl3Only or gpl3Plus: https://github.com/8go/matrix-commander/issues/29
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = [ maintainers.seb314 ];
