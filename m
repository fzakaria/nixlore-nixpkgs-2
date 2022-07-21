From: "Wanja Hentze" <wanja.hentze@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] vim: 8.2.4816 -> 8.2.5172
Date: Thu, 21 Jul 2022 16:29:08 +0000
Message-ID: <182354.patch.263f66ee2a17@nixpkgs.nixlore.dev>
In-Reply-To: <182354@nixpkgs.nixlore.dev>
References: <182354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182354/commits/263f66ee2a17b22241aabed0c555347d0a643533
X-GitHub-Login: IzumiRaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following CVEs:
https://nvd.nist.gov/vuln/detail/CVE-2022-1927
https://nvd.nist.gov/vuln/detail/CVE-2022-2207
https://nvd.nist.gov/vuln/detail/CVE-2022-2210
https://nvd.nist.gov/vuln/detail/CVE-2022-2175
https://nvd.nist.gov/vuln/detail/CVE-2022-1616
https://nvd.nist.gov/vuln/detail/CVE-2022-1619
https://nvd.nist.gov/vuln/detail/CVE-2022-1621
https://nvd.nist.gov/vuln/detail/CVE-2022-1629
https://nvd.nist.gov/vuln/detail/CVE-2022-1720
https://nvd.nist.gov/vuln/detail/CVE-2022-1733
https://nvd.nist.gov/vuln/detail/CVE-2022-1735
https://nvd.nist.gov/vuln/detail/CVE-2022-1769
https://nvd.nist.gov/vuln/detail/CVE-2022-1785
https://nvd.nist.gov/vuln/detail/CVE-2022-1796
https://nvd.nist.gov/vuln/detail/CVE-2022-1851
https://nvd.nist.gov/vuln/detail/CVE-2022-1886
https://nvd.nist.gov/vuln/detail/CVE-2022-1898
https://nvd.nist.gov/vuln/detail/CVE-2022-1942
https://nvd.nist.gov/vuln/detail/CVE-2022-2124
https://nvd.nist.gov/vuln/detail/CVE-2022-2125
https://nvd.nist.gov/vuln/detail/CVE-2022-2126
https://nvd.nist.gov/vuln/detail/CVE-2022-2129
https://nvd.nist.gov/vuln/detail/CVE-2022-2182
https://nvd.nist.gov/vuln/detail/CVE-2022-2183
https://nvd.nist.gov/vuln/detail/CVE-2022-2206
https://nvd.nist.gov/vuln/detail/CVE-2022-1620
https://nvd.nist.gov/vuln/detail/CVE-2022-1674
https://nvd.nist.gov/vuln/detail/CVE-2022-1771
https://nvd.nist.gov/vuln/detail/CVE-2022-2208

Changes: https://github.com/vim/vim/compare/v8.2.4816...v8.2.5172
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 8c5058658495..a47dd56ea076 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,12 +1,12 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "8.2.4816";
+  version = "8.2.5172";
 
   src = fetchFromGitHub {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    sha256 = "1lgqr3ki50hwkz4vhdyaryirrs99qq4kgkhmpx7ygvn6aj2wapg5";
+    sha256 = "sha256-ycp9K7IpXBFLE9DV9/iQ+N1H7EMD/tP/KGv2VOXoDvE=";
   };
 
   enableParallelBuilding = true;
