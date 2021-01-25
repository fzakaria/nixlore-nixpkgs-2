From: "Even Brenden" <evenbrenden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jotta-cli: 0.7.35160 -> 0.9.38023
Date: Mon, 25 Jan 2021 12:52:03 +0000
Message-ID: <110766.patch.b27bc8378960@nixpkgs.nixlore.dev>
In-Reply-To: <110766@nixpkgs.nixlore.dev>
References: <110766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110766/commits/b27bc8378960de5ac887047d17e097be7b915b6d
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jotta-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/jotta-cli/default.nix b/pkgs/applications/misc/jotta-cli/default.nix
index 069d98111cc4..a4b2dd6ae6e0 100644
--- a/pkgs/applications/misc/jotta-cli/default.nix
+++ b/pkgs/applications/misc/jotta-cli/default.nix
@@ -5,10 +5,10 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "jotta-cli";
-  version = "0.7.35160";
+  version = "0.9.38023";
   src = fetchzip {
       url = "https://repo.jotta.us/archives/linux/${arch}/jotta-cli-${version}_linux_${arch}.tar.gz";
-      sha256 = "00fzycy199l9y738cj71s88qz96ppczb5sqsk3x9w4jj4m6ks239";
+      sha256 = "0whbf7sb4i3g1f6yps3a6l3f0z3dg681ypax4snxw5vchi3h99kc";
       stripRoot = false;
     };
 
