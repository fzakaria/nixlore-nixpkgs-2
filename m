From: "Ross Light" <ross@zombiezen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add spacing around `subPackages` list
Date: Thu, 28 Jul 2022 22:50:58 +0000
Message-ID: <183514.patch.3231434c06f7@nixpkgs.nixlore.dev>
In-Reply-To: <183514@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514/commits/3231434c06f740406191393512070cf516f3f500
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/tools/networking/ghz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
index 3276cbe82562..4cfd319b9339 100644
--- a/pkgs/tools/networking/ghz/default.nix
+++ b/pkgs/tools/networking/ghz/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   proxyVendor = true;
   vendorSha256 = "sha256-R1OB4jTmyyS2O91vqSNjmSA19KutHzPLcLQ7R7tCsIA=";
 
-  subPackages = ["cmd/ghz" "cmd/ghz-web"];
+  subPackages = [ "cmd/ghz" "cmd/ghz-web" ];
 
   ldflags = [ "-s" "-w" ];
 
