From: "polyrtm" <33792615+polyrtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove trailing whitespace
Date: Sun, 15 May 2022 16:06:55 +0000
Message-ID: <173159.patch.ec200f9624da@nixpkgs.nixlore.dev>
In-Reply-To: <173159@nixpkgs.nixlore.dev>
References: <173159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173159/commits/ec200f9624da4f68587ba0b8344bb67da11f373b
X-GitHub-Login: polyrtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: fortune <lythe1107@gmail.com>
---
 pkgs/applications/window-managers/river/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 243bd87293a2..bc1606dc19b9 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     See https://github.com/riverwm/river/blob/7ffa2f4b9e7abf7d152134f555373c2b63ccfc1d/river/main.zig#L56
   */
   installFlags = [ "DESTDIR=$(out)" ];
-  
+ 
   passthru.providedSessions = [ "river" ];
 
   meta = with lib; {
