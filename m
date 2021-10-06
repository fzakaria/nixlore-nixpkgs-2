From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: unstable-2021-09-21 -> unstable-2021-10-03
Date: Wed, 06 Oct 2021 04:31:24 +0000
Message-ID: <140706.patch.dd57053d9ad2@nixpkgs.nixlore.dev>
In-Reply-To: <140706@nixpkgs.nixlore.dev>
References: <140706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140706/commits/dd57053d9ad282c5e8c3fa3fbb1e1b612b212f74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/moonraker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/moonraker/default.nix b/pkgs/servers/moonraker/default.nix
index 00d721be2e83..9e1c82836c2c 100644
--- a/pkgs/servers/moonraker/default.nix
+++ b/pkgs/servers/moonraker/default.nix
@@ -15,13 +15,13 @@ let
   ]);
 in stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "unstable-2021-09-21";
+  version = "unstable-2021-10-03";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "2447ccab6252fddc829da3eec8b29d1abe3dee60";
-    sha256 = "qaorF26e2pkOCxiUfo8MOPQVpZjx5G1uo66jFoQpMcs=";
+    rev = "c3f1b290f8667f771f2d58a3f012e87853c4e85c";
+    sha256 = "a49sVvgzpGHrjWbSH6GiH5kGeXm1LrLgd+lKv7Xxi9w=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
