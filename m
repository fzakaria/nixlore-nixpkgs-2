From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipman: Fix removed repository
Date: Sat, 07 Oct 2023 15:55:42 +0000
Message-ID: <259597.patch.4e7d39d71602@nixpkgs.nixlore.dev>
In-Reply-To: <259597@nixpkgs.nixlore.dev>
References: <259597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259597/commits/4e7d39d716025e9dc3d3af8155a09c875a8d66ca
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/clipman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/clipman/default.nix b/pkgs/tools/wayland/clipman/default.nix
index d7ff425e1a3d..cf229b3c2e72 100644
--- a/pkgs/tools/wayland/clipman/default.nix
+++ b/pkgs/tools/wayland/clipman/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   version = "1.6.2";
 
   src = fetchFromGitHub {
-    owner = "yory8";
+    owner = "chmouel";
     repo = pname;
     rev = "v${version}";
     sha256 = "sha256-lahya0w1bgcTnpxANxNT2MIWu5yVUdqQl19kQzwUdAw=";
@@ -32,7 +32,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/yory8/clipman";
+    homepage = "https://github.com/chmouel/clipman";
     description = "A simple clipboard manager for Wayland";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ ma27 ];
