From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tockloader: add changelog to meta
Date: Tue, 11 Apr 2023 06:44:15 +0000
Message-ID: <225695.patch.1d391acf5f49@nixpkgs.nixlore.dev>
In-Reply-To: <225695@nixpkgs.nixlore.dev>
References: <225695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225695/commits/1d391acf5f496f3e8e0b5f693445f53101bfc2be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/tockloader/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/tockloader/default.nix b/pkgs/development/tools/misc/tockloader/default.nix
index 8924cbf2fae5..b3d042cf64d1 100644
--- a/pkgs/development/tools/misc/tockloader/default.nix
+++ b/pkgs/development/tools/misc/tockloader/default.nix
@@ -28,9 +28,10 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = with lib; {
+    description = "Tool for programming Tock onto hardware boards";
     homepage = "https://github.com/tock/tockloader";
+    changelog = "https://github.com/tock/tockloader/releases/tag/v${version}";
     license = licenses.mit;
-    description = "Tool for programming Tock onto hardware boards";
     maintainers = with maintainers; [ ];
   };
 }
