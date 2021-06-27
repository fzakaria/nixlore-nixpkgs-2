From: "Andrew Bueide" <andrew@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove self from maintainers due to failing test
Date: Sun, 27 Jun 2021 06:27:21 +0000
Message-ID: <128279.patch.58fa3e7f4147@nixpkgs.nixlore.dev>
In-Reply-To: <128279@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279/commits/58fa3e7f414733adcae3989042169c8dd9da82e4
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot4/default.nix b/pkgs/development/tools/godot4/default.nix
index 59f04a36ccf5..659ae84143cd 100644
--- a/pkgs/development/tools/godot4/default.nix
+++ b/pkgs/development/tools/godot4/default.nix
@@ -66,6 +66,6 @@ in stdenv.mkDerivation rec {
     description = "Free and Open Source 2D and 3D game engine";
     license     = licenses.mit;
     platforms   = [ "i686-linux" "x86_64-linux" ];
-    maintainers = with maintainers; [ abueide twey ];
+    maintainers = with maintainers; [ twey ];
   };
 }
