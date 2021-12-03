From: "GGG KILLER" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jackett: 0.20.105 -> 0.20.123
Date: Fri, 03 Dec 2021 18:16:48 +0000
Message-ID: <148494.patch.c1ae77c80d83@nixpkgs.nixlore.dev>
In-Reply-To: <148494@nixpkgs.nixlore.dev>
References: <148494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148494/commits/c1ae77c80d83dc8e17fb95ae2bc73d40b37a1484
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index d4301342a90a..f7dd1c927f8a 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.105";
+  version = "0.20.123";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "q96EYyuUSIDKqe2DkC2wWS396AQ9njf2DDY2qaEFHXQ=";
+    sha256 = "H4DQOEjRw0Sbcy1+xytRkb8cXZu2azZUd5zBSG1EzjE=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
