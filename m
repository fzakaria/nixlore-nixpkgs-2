From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scantailor: 0.9.12.1 -> 0.9.12.2
Date: Tue, 07 Dec 2021 01:38:28 +0000
Message-ID: <149195.patch.1aad4fbacc11@nixpkgs.nixlore.dev>
In-Reply-To: <149195@nixpkgs.nixlore.dev>
References: <149195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149195/commits/1aad4fbacc11af228fa1430b7b27f75ec08f82de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/scantailor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/scantailor/default.nix b/pkgs/applications/graphics/scantailor/default.nix
index a0e52ab5d303..e76d4fe7269f 100644
--- a/pkgs/applications/graphics/scantailor/default.nix
+++ b/pkgs/applications/graphics/scantailor/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "scantailor";
-  version = "0.9.12.1";
+  version = "0.9.12.2";
 
   src = fetchurl {
     url = "https://github.com/scantailor/scantailor/archive/RELEASE_${lib.replaceStrings ["."] ["_"] version}.tar.gz";
-    sha256 = "1pjx3a6hs16az6rki59bchy3biy7jndjx8r125q01aq7lbf5npgg";
+    sha256 = "sha256-H3uWu+UXnUbjMq6o1RulBUX+fFEIEeUViLakkZ5P7qs=";
   };
 
   nativeBuildInputs = [ cmake ];
