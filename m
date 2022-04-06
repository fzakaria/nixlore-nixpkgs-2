From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: 2.2.1 -> 2.2.1-1
Date: Wed, 06 Apr 2022 18:03:55 +0000
Message-ID: <167565.patch.09c2baedb035@nixpkgs.nixlore.dev>
In-Reply-To: <167565@nixpkgs.nixlore.dev>
References: <167565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167565/commits/09c2baedb03516a28895d2311bd71f2bcdf1d13e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zabbix-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/zabbix-cli/default.nix b/pkgs/tools/misc/zabbix-cli/default.nix
index 3732361ea834..52c6bc7d3c04 100644
--- a/pkgs/tools/misc/zabbix-cli/default.nix
+++ b/pkgs/tools/misc/zabbix-cli/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zabbix-cli";
-  version = "2.2.1";
+  version = "2.2.1-1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "usit-gd";
     repo = "zabbix-cli";
-    rev = version;
-    sha256 = "0wzmrn8p09ksqhhgawr179c4az7p2liqr0l4q2dra62bxliawyqz";
+    rev = "refs/tags/debian/${version}";
+    sha256 = "sha256-Fjz6k7pAj075jUwfPc9S0I5wtG+80tvPGnp1xcvcYy0=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
