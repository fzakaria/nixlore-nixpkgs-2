From: "Armin1402" <github@armin.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] confluence 7.12.2 > 7.12.5
Date: Mon, 06 Sep 2021 10:57:47 +0000
Message-ID: <136881.patch.5e73644cc36f@nixpkgs.nixlore.dev>
In-Reply-To: <136881@nixpkgs.nixlore.dev>
References: <136881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136881/commits/5e73644cc36fb1b390755c4e83dd2e7fb352dab9
X-GitHub-Login: armin1402
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/confluence.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index 2928688e5ddd..1f1f9deb9535 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -8,11 +8,11 @@ assert withMysql -> (mysql_jdbc != null);
 
 stdenvNoCC.mkDerivation rec {
   pname = "atlassian-confluence";
-  version = "7.12.2";
+  version = "7.12.5";
 
   src = fetchurl {
     url = "https://product-downloads.atlassian.com/software/confluence/downloads/${pname}-${version}.tar.gz";
-    sha256 = "sha256-SZFyHU6Uy/opwfW0B+hnp+3wQkf+6w2/P25JH+BfLGY=";
+    sha256 = "1r096ajji2l1x6wn8yc3hk44sa63kis9xh17yxqa5lkfn343w46z";
   };
 
   buildPhase = ''
