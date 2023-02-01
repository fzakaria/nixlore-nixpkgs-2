From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] jackett: 0.20.2352 -> 0.20.2365
Date: Wed, 01 Feb 2023 04:43:03 +0000
Message-ID: <213905.patch.f96183063aa7@nixpkgs.nixlore.dev>
In-Reply-To: <213905@nixpkgs.nixlore.dev>
References: <213905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213905/commits/f96183063aa761e7c8831a48554f9cdb81ae4a4e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 659eadaf12fe7be4e13999f853260a571a169468)
---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 8293c9589abc..83af4bd772b8 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.2352";
+  version = "0.20.2365";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "vxe5B+R5zxKlvnxnXXw9tfgtXGNlEZF3z14NZ7pA3zE=";
+    sha256 = "ROnqVJuTotIii87DRVEJ9AKiqZluFEOfVVu6669x2og=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
