From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.20.709 -> 0.20.740
Date: Mon, 21 Mar 2022 20:39:53 +0000
Message-ID: <165168.patch.cbceae795550@nixpkgs.nixlore.dev>
In-Reply-To: <165168@nixpkgs.nixlore.dev>
References: <165168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165168/commits/cbceae795550e12875119a73f689cec54f5446eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 69e891fe595e..9a7f77442158 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.709";
+  version = "0.20.740";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "Gx1VHjs37XBcvw20pQNrA/meLuVmogdGIzroRXvTv5Q=";
+    sha256 = "lmbE7UvDHPBT987N/lXwwY/nDRssA3CGhwX6rjDkN+I=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
