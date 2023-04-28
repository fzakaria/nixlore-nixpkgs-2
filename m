From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pproxy: 2.3.7 -> 2.7.8
Date: Fri, 28 Apr 2023 09:24:43 +0000
Message-ID: <228703.patch.90614464d43e@nixpkgs.nixlore.dev>
In-Reply-To: <228703@nixpkgs.nixlore.dev>
References: <228703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228703/commits/90614464d43ef97ec0c001e7aace925e27c9b269
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qwj/python-proxy/compare/7fccf8dd62204f34b0aa3a70fc568fd6ddff7728...2.7.8
---
 pkgs/development/python-modules/pproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
index 0673a3f8dba3..5a9588372d1c 100644
--- a/pkgs/development/python-modules/pproxy/default.nix
+++ b/pkgs/development/python-modules/pproxy/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pproxy";
-  version = "2.3.7";
+  version = "2.7.8";
 
   disabled = isPy27;
 
