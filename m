From: "malte-v" <34393802+malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libobjc2: unmark aarch64 as bad platform
Date: Sat, 26 Sep 2020 12:05:39 +0000
Message-ID: <98855.patch.d0e502eb7006@nixpkgs.nixlore.dev>
In-Reply-To: <98855@nixpkgs.nixlore.dev>
References: <98855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98855/commits/d0e502eb700669d8232a8517af4b58818dc14207
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/libobjc2/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/gnustep/libobjc2/default.nix b/pkgs/desktops/gnustep/libobjc2/default.nix
index 0124e91a9b7c..8cf47d1fb7bb 100644
--- a/pkgs/desktops/gnustep/libobjc2/default.nix
+++ b/pkgs/desktops/gnustep/libobjc2/default.nix
@@ -21,6 +21,5 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ ashalkhakov matthewbauer ];
     platforms = platforms.unix;
-    badPlatforms = [ "aarch64-linux" ];
   };
 }
