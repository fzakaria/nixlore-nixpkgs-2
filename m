From: "Heinz Deinhart" <w_github@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ddnet: 16.0.1 -> 16.0.2
Date: Wed, 30 Mar 2022 08:01:15 +0000
Message-ID: <166379.patch.70f50a9dfbbd@nixpkgs.nixlore.dev>
In-Reply-To: <166379@nixpkgs.nixlore.dev>
References: <166379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166379/commits/70f50a9dfbbde9bdec0a91cccf347039009b8448
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 2aa88ab59315..7f02b86eceb5 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "16.0.1";
+  version = "16.0.2";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = pname;
     rev = version;
-    sha256 = "sha256-QbMiq4vb5yDUG0p7oYcxy4+u47okHIjVTJl/b5MimBQ=";
+    sha256 = "sha256-zPXXBZWxO38PXMtCzXE+PykXD0hqog2VgX5P9fowSjM=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
