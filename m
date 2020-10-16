From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.janus: 0.5.0 -> 0.6.0
Date: Fri, 16 Oct 2020 21:09:18 +0000
Message-ID: <100760.patch.05e775b45d2d@nixpkgs.nixlore.dev>
In-Reply-To: <100760@nixpkgs.nixlore.dev>
References: <100760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100760/commits/05e775b45d2d448c816b24aca5d2af289255bd42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/janus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/janus/default.nix b/pkgs/development/python-modules/janus/default.nix
index 1999a625e4b8..b8263560a795 100644
--- a/pkgs/development/python-modules/janus/default.nix
+++ b/pkgs/development/python-modules/janus/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "janus";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0700f5537d076521851d19b7625545c5e76f6d5792ab17984f28230adcc3b34c";
+    sha256 = "7bc6a9b99f401978113937f477b30ef5a104897e92f6f831aa5b95b57d103eb1";
   };
 
   disabled = pythonOlder "3.6";
