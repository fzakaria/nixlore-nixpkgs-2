From: "Ethel Morgan" <eth@ethulhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reuse: 0.10.1 -> 0.11.0
Date: Sat, 23 May 2020 13:02:36 +0000
Message-ID: <88686.patch.dde073abf8ae@nixpkgs.nixlore.dev>
In-Reply-To: <88686@nixpkgs.nixlore.dev>
References: <88686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88686/commits/dde073abf8aec5a442dbee24b8da29f083d7db46
X-GitHub-Login: ethulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/reuse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/reuse/default.nix b/pkgs/tools/package-management/reuse/default.nix
index cdeead932a42..b51f0d061a9f 100644
--- a/pkgs/tools/package-management/reuse/default.nix
+++ b/pkgs/tools/package-management/reuse/default.nix
@@ -4,13 +4,13 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "reuse";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "fsfe";
     repo = "reuse-tool";
     rev = "v${version}";
-    sha256 = "1g1hf19p8065h64hmyjg6bpv1g0in8093y6zkd8kxmv30nvmyq7q";
+    sha256 = "08dzvrv28ylbq1bm16lakwzyqq530fcbrl71k33zyb84mvgszy97";
   };
 
   propagatedBuildInputs = [
