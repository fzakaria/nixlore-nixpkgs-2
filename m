From: "Jeffrey Lau" <jeffrey.lau@ribose.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnp: 0.16.2 -> 0.16.3
Date: Thu, 20 Apr 2023 09:20:31 +0000
Message-ID: <227225.patch.398334d76a3a@nixpkgs.nixlore.dev>
In-Reply-To: <227225@nixpkgs.nixlore.dev>
References: <227225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227225/commits/398334d76a3aac744a847a2982fe60684d4d3404
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rnp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
index e7cb9d763779..af59729f6f22 100644
--- a/pkgs/tools/security/rnp/default.nix
+++ b/pkgs/tools/security/rnp/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rnp";
-  version = "0.16.2";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "rnpgp";
     repo = "rnp";
     rev = "v${version}";
-    sha256 = "sha256-KHItrpuKXaLGF1mcpju/RJFnm2yPZyYq4eIoRGqf5Y8=";
+    sha256 = "sha256-kM3gBc5rbLJU7UXvWz4a9c+Ahi/d0z8R9S5t0B9Fts0=";
   };
 
   buildInputs = [ zlib bzip2 json_c botan2 ];
