From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wire-desktop: linux 3.31.3060 -> 3.32.3079
Date: Mon, 09 Oct 2023 14:13:18 +0000
Message-ID: <259996.patch.b95655aa89d4@nixpkgs.nixlore.dev>
In-Reply-To: <259996@nixpkgs.nixlore.dev>
References: <259996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259996/commits/b95655aa89d48eead61306ee09a4ca402c4caa16
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wire-desktop/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
index 2d1456842456..35b9187b8718 100644
--- a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
@@ -27,12 +27,12 @@ let
 
   version = {
     x86_64-darwin = "3.31.4556";
-    x86_64-linux = "3.31.3060";
+    x86_64-linux = "3.32.3079";
   }.${system} or throwSystem;
 
   hash = {
     x86_64-darwin = "sha256-qRRdt/TvSvQ3RiO/I36HT+C88+ev3gFcj+JaEG38BfU=";
-    x86_64-linux = "sha256-9LdTsBOE1IJH0OM+Ag7GJADsFRgYMjbPXBH6roY7Msg=";
+    x86_64-linux = "sha256-+4aRis141ctI50BtBwipoVtPoMGRs82ENqZ+y2ZlL58=";
   }.${system} or throwSystem;
 
   meta = with lib; {
