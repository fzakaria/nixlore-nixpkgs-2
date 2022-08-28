From: =?utf-8?q?F=C3=A1bio_Mendes?= <fabiomendesilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Sun, 28 Aug 2022 06:43:43 +0000
Message-ID: <188565.patch.103aacf17cce@nixpkgs.nixlore.dev>
In-Reply-To: <188565@nixpkgs.nixlore.dev>
References: <188565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188565/commits/103aacf17cce0935edf8da3dcb490c8935cb0feb
X-GitHub-Login: mendsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/tiled/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
index 5d7eaa0acad0..d2e7c1e7be0c 100644
--- a/pkgs/applications/editors/tiled/default.nix
+++ b/pkgs/applications/editors/tiled/default.nix
@@ -9,7 +9,7 @@ mkDerivation rec {
     owner = "bjorn";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-QYA2krbwH807BkzVST+/+sjSR6So/aGY/YenEjYxE48=";
+    sha256 = "13qk64v159w7znca3zd8li3x5j7spwzlkmac0qxws7zhns93d021";
   };
 
   nativeBuildInputs = [ pkg-config qmake ];
