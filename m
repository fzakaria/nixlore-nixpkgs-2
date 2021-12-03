From: "GGG KILLER" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] jackett: 0.20.170 -> 0.20.193
Date: Fri, 03 Dec 2021 18:16:52 +0000
Message-ID: <148494.patch.febafcd528a4@nixpkgs.nixlore.dev>
In-Reply-To: <148494@nixpkgs.nixlore.dev>
References: <148494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148494/commits/febafcd528a4c016cce75f7865883a2b5ae18beb
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 118acaa12ca4..3891dc449bf9 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.170";
+  version = "0.20.193";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "8S6dwCfLhTuhFhPQPN3B7kcc7YTYubFC1E0GWnwWzGs=";
+    sha256 = "nPOc+XpPob8l7zVcIFAAGPYi4vcf3dGHNxK3GhTND4M=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
