From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juju: 2.9.38 -> 3.0.2
Date: Sun, 05 Feb 2023 21:52:02 +0000
Message-ID: <214823.patch.8441676da304@nixpkgs.nixlore.dev>
In-Reply-To: <214823@nixpkgs.nixlore.dev>
References: <214823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214823/commits/8441676da3049b54259fad1570e61ea8cd69d5bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/juju/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/juju/default.nix b/pkgs/applications/networking/juju/default.nix
index e280b7390035..d0171f6eef95 100644
--- a/pkgs/applications/networking/juju/default.nix
+++ b/pkgs/applications/networking/juju/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "juju";
-  version = "2.9.38";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "juju";
     repo = "juju";
     rev = "juju-${version}";
-    sha256 = "sha256-QTO6MHiFx3nDXDaaVy7rCiR0ttBXt5oAw94/ZDTICOM=";
+    sha256 = "sha256-MZZ4xZpZM/DCc2FFti84E3DZMKOCy2YKZlTnz6FxSOo=";
   };
 
-  vendorHash = "sha256-QOu1azw3OUWaz7MRFGZ5CGX4bVegbFYp76/XpesnaUM=";
+  vendorHash = "sha256-y9ZcsPY7yKA2Ls72Z3hP3wSOh01y7ZKrebEmxIFhxhU=";
 
   # Disable tests because it attempts to use a mongodb instance
   doCheck = false;
