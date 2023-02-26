From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.cnvkit: normalize pname
Date: Sun, 26 Feb 2023 15:23:47 +0000
Message-ID: <218458.patch.f780ed4c6844@nixpkgs.nixlore.dev>
In-Reply-To: <218458@nixpkgs.nixlore.dev>
References: <218458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218458/commits/f780ed4c6844b7adc72c1d491a1f17211864d90d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cnvkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
index d00b36ff4527..b92401161a26 100644
--- a/pkgs/development/python-modules/cnvkit/default.nix
+++ b/pkgs/development/python-modules/cnvkit/default.nix
@@ -20,7 +20,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "CNVkit";
+  pname = "cnvkit";
   version = "0.9.10";
 
   src = fetchFromGitHub {
