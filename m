From: "superwhiskers" <whiskerdev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moarvm: 2023.06 -> 2023.08
Date: Tue, 22 Aug 2023 21:13:25 +0000
Message-ID: <250835.patch.b569c2c3539b@nixpkgs.nixlore.dev>
In-Reply-To: <250835@nixpkgs.nixlore.dev>
References: <250835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250835/commits/b569c2c3539bf390646a87fa4d76e4c9d3180347
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index 002c6620680e9..0bc35bac51b3e 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "moarvm";
-  version = "2023.06";
+  version = "2023.08";
 
   src = fetchFromGitHub {
     owner = "moarvm";
     repo = "moarvm";
     rev = version;
-    hash = "sha256-dMh1KwKh89ZUqIUPHOH9DPgxLWq37kW3hTTwsFe1imM=";
+    hash = "sha256-oYdXzbT+2L/nDySKq8ZYVuVfNgzLDiskwacOM1L4lzw=";
     fetchSubmodules = true;
   };
 
