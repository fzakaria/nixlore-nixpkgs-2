From: "Wes Payne" <noblepayne@noblepayne.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rlwrap: 0.46 -> 0.46.1
Date: Wed, 15 Feb 2023 09:07:44 +0000
Message-ID: <216459.patch.6fe39ee870b5@nixpkgs.nixlore.dev>
In-Reply-To: <216459@nixpkgs.nixlore.dev>
References: <216459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216459/commits/6fe39ee870b50bc6fa8ebe55bb78cb9ce57af8d2
X-GitHub-Login: noblepayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rlwrap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/rlwrap/default.nix b/pkgs/tools/misc/rlwrap/default.nix
index d5d86c198516..7886bac0f564 100644
--- a/pkgs/tools/misc/rlwrap/default.nix
+++ b/pkgs/tools/misc/rlwrap/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rlwrap";
-  version = "0.46";
+  version = "0.46.1";
 
   src = fetchFromGitHub {
     owner = "hanslub42";
     repo = "rlwrap";
     rev = "v${version}";
-    sha256 = "sha256-NlpVg1AimJn3VAbUl2GK1kaLkqU1Djw7/2Uc21AY0Jo=";
+    sha256 = "sha256-yKJXfdxfaCsmPtI0KmTzfFKY+evUuytomVrLsSCYDGo=";
   };
 
   postPatch = ''
