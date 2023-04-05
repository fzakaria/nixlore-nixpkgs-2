From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/streamripper/default.nix
Date: Wed, 05 Apr 2023 23:08:49 +0000
Message-ID: <224900.patch.976e85466510@nixpkgs.nixlore.dev>
In-Reply-To: <224900@nixpkgs.nixlore.dev>
References: <224900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224900/commits/976e85466510636a83eaac6efa3b813ba1a004b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/applications/audio/streamripper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/streamripper/default.nix b/pkgs/applications/audio/streamripper/default.nix
index a7f0f4a9d618..70ff4dd8605a 100644
--- a/pkgs/applications/audio/streamripper/default.nix
+++ b/pkgs/applications/audio/streamripper/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ glib libogg libvorbis libmad ];
 
   makeFlags = [
-    "AR=${stdenv.cc.bintools.targetPrefix}ar"  # for cross
+    "AR:=$(AR)"
   ];
 
   meta = with lib; {
