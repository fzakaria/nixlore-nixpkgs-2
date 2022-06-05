From: "Julio Borja Barra" <juboba@genial.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phrase-cli: 2.4.4 -> 2.4.10
Date: Sun, 05 Jun 2022 10:00:56 +0000
Message-ID: <176355.patch.ea7e34ac7e17@nixpkgs.nixlore.dev>
In-Reply-To: <176355@nixpkgs.nixlore.dev>
References: <176355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176355/commits/ea7e34ac7e178f00d890365e621daaf13a5c8f48
X-GitHub-Login: juboba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/phrase-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/phrase-cli/default.nix b/pkgs/tools/misc/phrase-cli/default.nix
index d5a4c0e42985..a4e2819cea4b 100644
--- a/pkgs/tools/misc/phrase-cli/default.nix
+++ b/pkgs/tools/misc/phrase-cli/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "phrase-cli";
-  version = "2.4.4";
+  version = "2.4.10";
 
   src = fetchFromGitHub {
     owner = "phrase";
     repo = "phrase-cli";
     rev = version;
-    sha256 = "0xlfcj0jd6x4ynzg6d0p3wlmfq660w3zm13nzx04jfcjnks9sqvl";
+    sha256 = "sha256-dI11Y2sykEw1qsIpNJmzjyGbKcBw8rSx7etu7yE9peQ=";
   };
 
-  vendorSha256 = "1ablrs3prw011bpad8vn87y3c81q44mps873nhj278hlkz6im34g";
+  vendorSha256 = "sha256-er8zQW1HT+xIi9l2AtI+LK2ijHUdBOyIYNzCsVx0a+Q=";
 
   postInstall = ''
     ln -s $out/bin/phrase-cli $out/bin/phrase
