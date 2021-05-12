From: "Victor Roest" <victor@xirion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent-jesec: 0.9.8-r10 -> 0.9.8-r13
Date: Wed, 12 May 2021 22:07:47 +0000
Message-ID: <122779.patch.83a8517e5a3a@nixpkgs.nixlore.dev>
In-Reply-To: <122779@nixpkgs.nixlore.dev>
References: <122779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122779/commits/83a8517e5a3ac9a1fb14e6f9d95bc2bf67994273
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/rtorrent-jesec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
index 4d19a82eb3c5..5b973a84ebc8 100644
--- a/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
+++ b/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "rtorrent-jesec";
-  version = "0.9.8-r10";
+  version = "0.9.8-r13";
 
   src = fetchFromGitHub {
     owner = "jesec";
     repo = "rtorrent";
     rev = "v${version}";
-    sha256 = "sha256-Ge5W1rLaneUA7LxnBuMO/jQlqLOUKFf3gaAAlRr/qeM=";
+    sha256 = "1srn1ms7dvsn994zvb8i4m6gc144ygc7wc2a23bma79cqpl7drlw";
   };
 
   nativeBuildInputs = [ cmake ];
