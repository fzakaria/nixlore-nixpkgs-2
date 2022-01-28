From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/science/electronics/verilator/default.nix
Date: Fri, 28 Jan 2022 10:41:53 +0000
Message-ID: <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
In-Reply-To: <157122@nixpkgs.nixlore.dev>
References: <157122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157122/commits/7b074215726027e6d4315772873253e4368548f8
X-GitHub-Login: nekronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/verilator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index e4a62c0d5d6c..5ee89dfa8c43 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   doCheck = false;
   checkTarget = "test";
 
-  preConfigurePhases = ''
+  preConfigure = ''
     autoconf
   '';
 
