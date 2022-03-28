From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/jacktrip/default.nix
Date: Mon, 28 Mar 2022 20:24:33 +0000
Message-ID: <166137.patch.04b562a53a9e@nixpkgs.nixlore.dev>
In-Reply-To: <166137@nixpkgs.nixlore.dev>
References: <166137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166137/commits/04b562a53a9ec51924a859e9514a4d2c921c227b
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jacktrip/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/jacktrip/default.nix b/pkgs/applications/audio/jacktrip/default.nix
index fe54e6a4c670..7dd60a6c4d1b 100644
--- a/pkgs/applications/audio/jacktrip/default.nix
+++ b/pkgs/applications/audio/jacktrip/default.nix
@@ -25,7 +25,9 @@ mkDerivation rec {
     sha256 = "sha256-sfAYMTnBjT4LkgksyzDGGy97NLX5ljjhNDFioQnTzLs=";
   };
 
-  preConfigure = ''rm build'';
+  preConfigure = ''
+    rm build
+  '';
 
   buildInputs = [
     rtaudio
