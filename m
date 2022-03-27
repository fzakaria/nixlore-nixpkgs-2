From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: unstable-2022-03-10 -> unstable-2022-03-25
Date: Sun, 27 Mar 2022 00:08:51 +0000
Message-ID: <165896.patch.cb812eb03a9a@nixpkgs.nixlore.dev>
In-Reply-To: <165896@nixpkgs.nixlore.dev>
References: <165896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165896/commits/cb812eb03a9aa105cb80df9949d0ddcdbf45b1c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/moonraker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/moonraker/default.nix b/pkgs/servers/moonraker/default.nix
index 2350cd18042a..1f28a6bacfce 100644
--- a/pkgs/servers/moonraker/default.nix
+++ b/pkgs/servers/moonraker/default.nix
@@ -20,13 +20,13 @@ let
   ]);
 in stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "unstable-2022-03-10";
+  version = "unstable-2022-03-25";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "ee312ee9c6597c8d077d7c3208ccea4e696c97ca";
-    sha256 = "l0VOQIfKgZ/Je4z+SKhWMgYzxye8WKs9W1GkNs7kABo=";
+    rev = "384ab71d729cf75c5471d1ac4783a2a6c0a399d3";
+    sha256 = "PWgZZLhwifc9wBeY+OmkUE7jGg8S0IG0TxF9ORC2fu8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
