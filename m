From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mudlet: 4.16.0 -> 4.17.0
Date: Sun, 19 Mar 2023 13:05:32 +0000
Message-ID: <222014.patch.fcb4e6e189ee@nixpkgs.nixlore.dev>
In-Reply-To: <222014@nixpkgs.nixlore.dev>
References: <222014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222014/commits/fcb4e6e189eee90faa07d9d1a35902188ff43182
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Mudlet from v4.16.0 to v4.17.0. See the upstream release
notes[0] for more information.

[0]: https://github.com/Mudlet/Mudlet/releases/tag/Mudlet-4.17.0
---
 pkgs/games/mudlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 74bae74e56d1..709cccab9366 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -54,14 +54,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mudlet";
-  version = "4.16.0";
+  version = "4.17.0";
 
   src = fetchFromGitHub {
     owner = "Mudlet";
     repo = "Mudlet";
     rev = "Mudlet-${version}";
     fetchSubmodules = true;
-    hash = "sha256-HrrEbcMv35IGmYD1L1zmdcpYdFM2PLBEqPY+jMJioTA=";
+    hash = "sha256-j0d37C1TTb6ggXk1wTaqEcBKwsxE/B7Io90gTkc2q0M=";
   };
 
   nativeBuildInputs = [
