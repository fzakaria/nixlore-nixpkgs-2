From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coturn: converted hash with 'nix-hash --to-base16 --type sha256'
Date: Mon, 11 Jan 2021 19:37:22 +0000
Message-ID: <109043.patch.bc68ff99cc87@nixpkgs.nixlore.dev>
In-Reply-To: <109043@nixpkgs.nixlore.dev>
References: <109043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109043/commits/bc68ff99cc87399034ebf0c65db6024a946c2c50
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/coturn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index dba65cafd0c8..1707d11b2852 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       name = "CVE-2020-26262.patch";
       url = "https://github.com/coturn/coturn/commit/abfe1fd08d78baa0947d17dac0f7411c3d948e4d.patch";
-      sha256 = "sha256-BuC5IEPWr82W8s9RTGDReYdkL0FAPPsXzDXzfHxya6Q=";
+      sha256 = "06e0b92043d6afcd96f2cf514c60d17987642f41403cfb17cc35f37c7c726ba4";
     })
   ];
 
