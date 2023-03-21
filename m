From: "Kira" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disfetch: 3.6 -> 3.7
Date: Tue, 21 Mar 2023 10:13:59 +0000
Message-ID: <222325.patch.cc66f0224605@nixpkgs.nixlore.dev>
In-Reply-To: <222325@nixpkgs.nixlore.dev>
References: <222325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222325/commits/cc66f02246052f8035a27c94c08fc723e0171443
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/disfetch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
index 57ab08971861..90c2c06626cd 100644
--- a/pkgs/tools/misc/disfetch/default.nix
+++ b/pkgs/tools/misc/disfetch/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "disfetch";
-  version = "3.6";
+  version = "3.7";
 
   src = fetchFromGitHub {
     owner = "q60";
     repo = "disfetch";
     rev = version;
-    sha256 = "sha256-/Not2jNwk3jX8TLN7CT3JXDilatSYXPaudGKNAgQDPY=";
+    sha256 = "sha256-xzOE+Pnx0qb3B9vWWrF5Q0nhUo0QYBUO6j6al8N3deY=";
   };
 
   dontBuild = true;
