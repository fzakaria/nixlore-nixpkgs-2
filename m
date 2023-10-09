From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wire-desktop: mac 3.31.4556 -> 3.32.4589
Date: Mon, 09 Oct 2023 14:13:19 +0000
Message-ID: <259996.patch.38c38c7cd6c6@nixpkgs.nixlore.dev>
In-Reply-To: <259996@nixpkgs.nixlore.dev>
References: <259996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259996/commits/38c38c7cd6c69800537716e620dc511da700120e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wire-desktop/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
index 35b9187b8718..c06a76a17929 100644
--- a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
@@ -26,12 +26,12 @@ let
   pname = "wire-desktop";
 
   version = {
-    x86_64-darwin = "3.31.4556";
+    x86_64-darwin = "3.32.4589";
     x86_64-linux = "3.32.3079";
   }.${system} or throwSystem;
 
   hash = {
-    x86_64-darwin = "sha256-qRRdt/TvSvQ3RiO/I36HT+C88+ev3gFcj+JaEG38BfU=";
+    x86_64-darwin = "sha256-PDAZCnkgzlausdtwycK+PHfp+zmL33VnX6RzCsgBTZ4=";
     x86_64-linux = "sha256-+4aRis141ctI50BtBwipoVtPoMGRs82ENqZ+y2ZlL58=";
   }.${system} or throwSystem;
 
