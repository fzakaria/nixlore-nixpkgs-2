From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] AusweisApp2: 1.26.3 -> 1.26.4
Date: Fri, 28 Apr 2023 16:05:18 +0000
Message-ID: <228750.patch.993d5c3c25a4@nixpkgs.nixlore.dev>
In-Reply-To: <228750@nixpkgs.nixlore.dev>
References: <228750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228750/commits/993d5c3c25a4de965a52dd9fcb8ab9769c27be99
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Governikus/AusweisApp2/releases/tag/1.26.4
---
 pkgs/applications/misc/ausweisapp2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ausweisapp2/default.nix b/pkgs/applications/misc/ausweisapp2/default.nix
index c7ee1885686b..525ab9788c51 100644
--- a/pkgs/applications/misc/ausweisapp2/default.nix
+++ b/pkgs/applications/misc/ausweisapp2/default.nix
@@ -3,13 +3,13 @@
 
 mkDerivation rec {
   pname = "AusweisApp2";
-  version = "1.26.3";
+  version = "1.26.4";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp2";
     rev = version;
-    hash = "sha256-YI9/rMoe5Waw2e/tObvu+wi9dkmhEoG9v3ZQzkn4QH4=";
+    hash = "sha256-l/sPqXkr4rSMEbPi/ahl/74RYqNrjcb28v6/scDrh1w=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
