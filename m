From: =?utf-8?q?J=C3=B6rn_Gersdorf?= <j0xaf@j0xaf.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-shell: 0.21 -> 0.22
Date: Wed, 08 Dec 2021 19:30:11 +0000
Message-ID: <149698.patch.67f6fbd53107@nixpkgs.nixlore.dev>
In-Reply-To: <149698@nixpkgs.nixlore.dev>
References: <149698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149698/commits/67f6fbd5310795e7432e691bbc63e9025e04a14e
X-GitHub-Login: j0xaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/nixos-shell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/nixos-shell/default.nix b/pkgs/tools/virtualization/nixos-shell/default.nix
index 9f34fb99c754..4e54a8db6bf4 100644
--- a/pkgs/tools/virtualization/nixos-shell/default.nix
+++ b/pkgs/tools/virtualization/nixos-shell/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nixos-shell";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nixos-shell";
     rev = version;
-    sha256 = "sha256-HoY2diusDHXwR0BjYwKR3svLz5LrviE03yxyjWG9oPQ=";
+    sha256 = "sha256-a3NJJv7MscAXhIdr07gEAQDYX0Qgb6ax5E8zSdCIgE8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
