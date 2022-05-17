From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neofetch: split man output
Date: Tue, 17 May 2022 18:37:04 +0000
Message-ID: <173426.patch.db4a8eaaadcb@nixpkgs.nixlore.dev>
In-Reply-To: <173426@nixpkgs.nixlore.dev>
References: <173426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173426/commits/db4a8eaaadcbca414a33c2f671901757e7435255
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/neofetch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
index 729243cc9a02..9a6d03c6dcaf 100644
--- a/pkgs/tools/misc/neofetch/default.nix
+++ b/pkgs/tools/misc/neofetch/default.nix
@@ -27,6 +27,8 @@ stdenvNoCC.mkDerivation rec {
     })
   ];
 
+  outputs = [ "out" "man" ];
+
   strictDeps = true;
   buildInputs = [ bash ];
   nativeBuildInputs = [ makeWrapper ];
