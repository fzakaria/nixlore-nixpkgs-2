From: "GGG KILLER" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] jackett: 0.20.141 -> 0.20.170
Date: Fri, 03 Dec 2021 18:16:51 +0000
Message-ID: <148494.patch.f0b4680dfdbd@nixpkgs.nixlore.dev>
In-Reply-To: <148494@nixpkgs.nixlore.dev>
References: <148494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148494/commits/f0b4680dfdbd61c889c1d695f826b74abed3abf7
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index b93799966f47..118acaa12ca4 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.141";
+  version = "0.20.170";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "c6qZB8aTmhLqdpEe58bq7ycVetJCOAebZ+fhw9HvrQk=";
+    sha256 = "8S6dwCfLhTuhFhPQPN3B7kcc7YTYubFC1E0GWnwWzGs=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
