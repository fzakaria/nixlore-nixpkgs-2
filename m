From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] dnsrecon: 1.1.3 -> 1.1.4
Date: Fri, 05 May 2023 20:37:49 +0000
Message-ID: <230187.patch.8a161609e85b@nixpkgs.nixlore.dev>
In-Reply-To: <230187@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187/commits/8a161609e85b2f7e24aa43ab059e6beb2f8d6a99
X-GitHub-Login: selmison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darkoperator/dnsrecon/compare/1.1.3...1.1.4
---
 pkgs/tools/security/dnsrecon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/dnsrecon/default.nix b/pkgs/tools/security/dnsrecon/default.nix
index 8eb823c7f0f7..a63205d9ba06 100644
--- a/pkgs/tools/security/dnsrecon/default.nix
+++ b/pkgs/tools/security/dnsrecon/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dnsrecon";
-  version = "1.1.3";
+  version = "1.1.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "darkoperator";
     repo = pname;
     rev = version;
-    hash = "sha256-V4/6VUlMizy8EN8ajN56YF+COn3/dfmD0997R+iR86g=";
+    hash = "sha256-DtyYYNtv0Zk8103NN+vlnr3Etv0bAZ6+A2CXeZZgiUg=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
