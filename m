From: "GGG KILLER" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] jackett: 0.20.83 -> 0.20.105
Date: Fri, 03 Dec 2021 18:16:47 +0000
Message-ID: <148494.patch.aca2e2299f31@nixpkgs.nixlore.dev>
In-Reply-To: <148494@nixpkgs.nixlore.dev>
References: <148494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148494/commits/aca2e2299f3178dcb50fe7d76d35f72c035b4b65
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index a2d374b48665..d4301342a90a 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.83";
+  version = "0.20.105";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "SR7XHRC6LrkDy0cu3D7sP+UQcqGLyQ9tzAmGfglA7sk=";
+    sha256 = "q96EYyuUSIDKqe2DkC2wWS396AQ9njf2DDY2qaEFHXQ=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
