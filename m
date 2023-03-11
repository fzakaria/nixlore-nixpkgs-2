From: "Slin Lee" <slin@slinlee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gum: 0.8.0 -> 0.9.0
Date: Sat, 11 Mar 2023 19:18:01 +0000
Message-ID: <220718.patch.ba12ff02bd60@nixpkgs.nixlore.dev>
In-Reply-To: <220718@nixpkgs.nixlore.dev>
References: <220718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220718/commits/ba12ff02bd60e48034b4d4abb77ef9b284141bc5
X-GitHub-Login: slinlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gum/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/gum/default.nix b/pkgs/applications/misc/gum/default.nix
index d4bd7c63a722..1859b9968ffa 100644
--- a/pkgs/applications/misc/gum/default.nix
+++ b/pkgs/applications/misc/gum/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "gum";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-6x1t/PLs1dqlY5XQ1F0PDqZ/TofZ0h1hTc0C1sjn3fA=";
+    sha256 = "sha256-RpMbs23VHmrF+VsZMadpcsfz+q2yXs11HlLDE7dcdbg=";
   };
 
-  vendorSha256 = "sha256-rOBwhPXo4sTSI3j3rn3c5qWGnGFgkpeFUKgtzKBltbg=";
+  vendorSha256 = "sha256-L+M2ljAAsj74uvNOCvH189UG6Nq3KPHCWZTdPX/r2h8=";
 
   nativeBuildInputs = [
     installShellFiles
