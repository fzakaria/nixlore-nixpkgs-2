From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvdiff: use sri hash
Date: Fri, 11 Aug 2023 02:41:59 +0000
Message-ID: <248452.patch.15491b95a32d@nixpkgs.nixlore.dev>
In-Reply-To: <248452@nixpkgs.nixlore.dev>
References: <248452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248452/commits/15491b95a32dcf7309cf66eeacc9e77057d00b12
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/csvdiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/csvdiff/default.nix b/pkgs/tools/text/csvdiff/default.nix
index f85d725d6ca4..236993b2dd25 100644
--- a/pkgs/tools/text/csvdiff/default.nix
+++ b/pkgs/tools/text/csvdiff/default.nix
@@ -11,10 +11,10 @@ buildGoModule rec {
     owner = "aswinkarthik";
     repo = "csvdiff";
     rev = "v${version}";
-    sha256 = "0cd1ikxsypjqisfnmr7zix3g7x8p892w77086465chyd39gpk97b";
+    hash = "sha256-66R5XxrNQ1YMMQicw0VCF/XzRo//5Gqdjlher/uMoTE=";
   };
 
-  vendorSha256 = "1612s4kc0r8zw5y2n6agwdx9kwhxkdrjzagn4g22lzmjq02a64xf";
+  vendorHash = "sha256-rhOjBMCyfirEI/apL3ObHfKZeuNPGSt84R9lwCbRIpg=";
 
   meta = with lib; {
     homepage = "https://aswinkarthik.github.io/csvdiff/";
