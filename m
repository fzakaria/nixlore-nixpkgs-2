From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorriso: 1.5.4.pl02 -> 1.5.6
Date: Sat, 10 Jun 2023 02:07:32 +0000
Message-ID: <236961.patch.a55bc57ccbbb@nixpkgs.nixlore.dev>
In-Reply-To: <236961@nixpkgs.nixlore.dev>
References: <236961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236961/commits/a55bc57ccbbbc8bc755dd1698a37ef632e7d7a1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/xorriso/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/cd-dvd/xorriso/default.nix b/pkgs/tools/cd-dvd/xorriso/default.nix
index 2dd1b24adbba..6b9dff847fac 100644
--- a/pkgs/tools/cd-dvd/xorriso/default.nix
+++ b/pkgs/tools/cd-dvd/xorriso/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xorriso";
-  version = "1.5.4.pl02";
+  version = "1.5.6";
 
   src = fetchurl {
     url = "mirror://gnu/xorriso/xorriso-${version}.tar.gz";
-    sha256 = "sha256-Psc5PUqdy/X3QwnCikFfVSJ+xidwuVrpk6yNejsVKXI=";
+    sha256 = "sha256-1La2a9BMScazWO5mR12AbW9tdIboARBqR9Mx3x8vj+s=";
   };
 
   doCheck = true;
