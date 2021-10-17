From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtorrent-jesec: 0.9.8-r14 -> 0.9.8-r15
Date: Sun, 17 Oct 2021 01:42:54 +0000
Message-ID: <141936.patch.f2963c2a9182@nixpkgs.nixlore.dev>
In-Reply-To: <141936@nixpkgs.nixlore.dev>
References: <141936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141936/commits/f2963c2a918202d118b812a816dd27fa33884f87
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/rtorrent-jesec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
index eeff6e91399d..c98a4218b2ba 100644
--- a/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
+++ b/pkgs/tools/networking/p2p/rtorrent-jesec/default.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "rtorrent-jesec";
-  version = "0.9.8-r14";
+  version = "0.9.8-r15";
 
   src = fetchFromGitHub {
     owner = "jesec";
     repo = "rtorrent";
     rev = "v${version}";
-    sha256 = "sha256-AbjzNIha3MkCZi6MuyUfPx9r3zeXeTUzkbD7uHB85lo=";
+    sha256 = "0sdf76yhyzgbgfmqwxxhyzdk0sqixl1jx8wqy0xxwh921grv10y9";
   };
 
   nativeBuildInputs = [ cmake ];
