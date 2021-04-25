From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: 0.9.2 -> 0.9.4
Date: Sun, 25 Apr 2021 20:04:57 +0000
Message-ID: <120635.patch.7b7ef90b2aeb@nixpkgs.nixlore.dev>
In-Reply-To: <120635@nixpkgs.nixlore.dev>
References: <120635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120635/commits/7b7ef90b2aeb2b2c38fb78f3ecb82ad62cc8a213
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bazarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index 1356f1c7a07c..24da18c4a877 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bazarr";
-  version = "0.9.2";
+  version = "0.9.4";
 
   src = fetchurl {
     url = "https://github.com/morpheus65535/bazarr/archive/v${version}.tar.gz";
-    sha256 = "16mh7v8z5ijr75pvavcj6225w6bg12qy1d1w9vm2d5axnfm3wfbk";
+    sha256 = "1qnzjqpwsvanfhd1yn5789yx4d3ijk9983llm0w5xnjz6rmcxrw5";
   };
 
   nativeBuildInputs = [ makeWrapper ];
