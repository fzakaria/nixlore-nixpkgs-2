From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.13.3 -> 4.13.4
Date: Tue, 02 Feb 2021 15:23:56 +0000
Message-ID: <111659.patch.889b1ec99c9e@nixpkgs.nixlore.dev>
In-Reply-To: <111659@nixpkgs.nixlore.dev>
References: <111659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111659/commits/889b1ec99c9ec368d32d45f340815cd99c6af08e
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index c125732cafcd..091104d44444 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -44,11 +44,11 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "samba";
-  version = "4.13.3";
+  version = "4.13.4";
 
   src = fetchurl {
     url = "mirror://samba/pub/samba/stable/${pname}-${version}.tar.gz";
-    sha256 = "0hb5fli4kgwg376c289mcmdqszd51vs8pzzrw7j6yr9k7za8a1f1";
+    sha256 = "0y2wc7njhyhg055krp878xfv9c3wbhrhzn02d5ich30hyxilrcx1";
   };
 
   outputs = [ "out" "dev" "man" ];
