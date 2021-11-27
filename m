From: =?utf-8?q?Aleksandar_Topuzovi=C4=87?= <aleksandar.topuzovic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus: 3.0.1 -> 3.1.0
Date: Sat, 27 Nov 2021 11:33:17 +0000
Message-ID: <147587.patch.592218648c26@nixpkgs.nixlore.dev>
In-Reply-To: <147587@nixpkgs.nixlore.dev>
References: <147587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147587/commits/592218648c26454862920beb5e891be92ac728e8
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/augustus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/augustus/default.nix b/pkgs/games/augustus/default.nix
index 4693e290da6a..c6258ddb24d7 100644
--- a/pkgs/games/augustus/default.nix
+++ b/pkgs/games/augustus/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "augustus";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "Keriew";
     repo = "augustus";
     rev = "v${version}";
-    sha256 = "03pmnwq6bahq854vh1vmv1vabb8cs0alca8f36id8dlz8bw95nik";
+    sha256 = "1axm4x3ca5r08sv1b4q8y9c15mkwqd3rnc8k09a2fn3plbk2p2j4";
   };
 
   nativeBuildInputs = [ cmake ];
