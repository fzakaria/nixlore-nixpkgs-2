From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snd: 20.3 -> 21.1
Date: Tue, 09 Mar 2021 16:01:15 +0000
Message-ID: <115561.patch.158252e6ff37@nixpkgs.nixlore.dev>
In-Reply-To: <115561@nixpkgs.nixlore.dev>
References: <115561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115561/commits/158252e6ff371cc9f20ce43bf1ba7c9df1ccc1a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/snd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/snd/default.nix b/pkgs/applications/audio/snd/default.nix
index 61d1647087ec..c45dfc59edf3 100644
--- a/pkgs/applications/audio/snd/default.nix
+++ b/pkgs/applications/audio/snd/default.nix
@@ -4,11 +4,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "snd-20.3";
+  name = "snd-21.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/snd/${name}.tar.gz";
-    sha256 = "016slh34gb6qqb38m8k9yg48rbhc5p12084szcwvanhh5v7fc7mk";
+    sha256 = "sha256-Y8q9wUEg7mhSDjnFD51NTnItrMzff/obX0bhHfq7u8s=";
   };
 
   nativeBuildInputs = [ pkg-config ];
