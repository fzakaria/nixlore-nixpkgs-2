From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Corrected icon url & hash
Date: Fri, 25 Aug 2023 21:50:55 +0000
Message-ID: <251459.patch.970b00cdd167@nixpkgs.nixlore.dev>
In-Reply-To: <251459@nixpkgs.nixlore.dev>
References: <251459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251459/commits/970b00cdd167c9682fbac74adc47d8f10ff1c514
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index 6634df97d3e0a..7f8ddcc73bd30 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -8,8 +8,8 @@ let
     sha256 = "sha256-z/LTsX65rN+AJbpCTzIabpgUadFe6SnRRDKOkexZyjQ=";
   };
   icon = fetchurl {
-    url = "https://www.remnote.io/remnote.png";
-    sha256 = "sha256-BylzKYH4Kk4N6AI1FrvOtpZEpRSUqBy3zuHh+XMjhA4=";
+    url = "https://www.remnote.io/icon.png";
+    sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
   };
   appexec = appimageTools.wrapType2 {
     inherit pname version src;
