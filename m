From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] try allowing x86_64-darwin as well
Date: Wed, 27 Jul 2022 08:04:51 +0000
Message-ID: <183077.patch.d8abdd64de0c@nixpkgs.nixlore.dev>
In-Reply-To: <183077@nixpkgs.nixlore.dev>
References: <183077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183077/commits/d8abdd64de0c942ff3b299f7b5705bf8212ad3a0
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/engineering/tango-controls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/engineering/tango-controls/default.nix b/pkgs/applications/science/engineering/tango-controls/default.nix
index 9a27bb18d160..510a401ffc8c 100644
--- a/pkgs/applications/science/engineering/tango-controls/default.nix
+++ b/pkgs/applications/science/engineering/tango-controls/default.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     mainProgram = "tango";
     license = with licenses; [ gpl3Only lgpl3Only ];
     maintainers = [ maintainers.pmiddend ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
   };
 }
