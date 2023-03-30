From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openasar: unstable-2023-01-13 -> unstable-2023-04-01
Date: Thu, 30 Mar 2023 16:15:12 +0000
Message-ID: <223930.patch.cc0655263f72@nixpkgs.nixlore.dev>
In-Reply-To: <223930@nixpkgs.nixlore.dev>
References: <223930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223930/commits/cc0655263f729e4dbb451b6d3493eb968d56bfae
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/openasar.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
index 95f1625f1af1..b6b564c78ece 100644
--- a/pkgs/applications/networking/instant-messengers/discord/openasar.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openasar";
-  version = "unstable-2023-01-13";
+  version = "unstable-2023-04-01";
 
   src = fetchFromGitHub {
     owner = "GooseMod";
     repo = "OpenAsar";
-    rev = "40b27dd1b8dd48277207db1b165c220c3441484c";
-    hash = "sha256-tDJxcnbX0REu8DX+bQ7i4JzvLl6lRyB7+/dnAJI18Ss=";
+    rev = "ac0ad4d48a1a198c0a8a784da973b96684b336a7";
+    hash = "sha256-Ul2fXH4yjGe2oub1uVYY0mPJ4ou79TdokxvxvCAPXqs=";
   };
 
   postPatch = ''
