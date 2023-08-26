From: "Vladyslav M" <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hack-font: unify output directory with other fonts
Date: Sat, 26 Aug 2023 08:06:10 +0000
Message-ID: <251540.patch.fbf2a55563ef@nixpkgs.nixlore.dev>
In-Reply-To: <251540@nixpkgs.nixlore.dev>
References: <251540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251540/commits/fbf2a55563efa85c8a98386a87130dfdc7dbe2a5
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/hack/default.nix b/pkgs/data/fonts/hack/default.nix
index 6c6bd1918dbf8..e39815a2e1538 100644
--- a/pkgs/data/fonts/hack/default.nix
+++ b/pkgs/data/fonts/hack/default.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 *.ttf -t $out/share/fonts/hack
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
 
     runHook postInstall
   '';
