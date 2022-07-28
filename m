From: "Ross Light" <ross@zombiezen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Remove proxyVendor
Date: Thu, 28 Jul 2022 22:50:59 +0000
Message-ID: <183514.patch.17aacedbbe87@nixpkgs.nixlore.dev>
In-Reply-To: <183514@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514/commits/17aacedbbe879d29561d344349b993b777c3044e
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ghz/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
index 4cfd319b9339..ddbb33ceceed 100644
--- a/pkgs/tools/networking/ghz/default.nix
+++ b/pkgs/tools/networking/ghz/default.nix
@@ -11,8 +11,7 @@ buildGoModule rec {
     sha256 = "sha256-5l2PeN+VxTaORAkmAfI9TCGd4W6y8BFs/eY4T9nYJuc=";
   };
 
-  proxyVendor = true;
-  vendorSha256 = "sha256-R1OB4jTmyyS2O91vqSNjmSA19KutHzPLcLQ7R7tCsIA=";
+  vendorSha256 = "sha256-qZD+qxjjFgyQDtjOQcilS4w2sS9I+7iCK2/ThaAJTy4=";
 
   subPackages = [ "cmd/ghz" "cmd/ghz-web" ];
 
