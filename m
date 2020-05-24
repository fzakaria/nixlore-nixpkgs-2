From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.traitsui: 6.1.3 -> 7.0.0
Date: Sun, 24 May 2020 02:50:27 +0000
Message-ID: <88739.patch.24016250b01a@nixpkgs.nixlore.dev>
In-Reply-To: <88739@nixpkgs.nixlore.dev>
References: <88739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88739/commits/24016250b01ad39b85ae72312276e2169fc9f3d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traitsui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/traitsui/default.nix b/pkgs/development/python-modules/traitsui/default.nix
index 617ba227c41e..de4cda058eec 100644
--- a/pkgs/development/python-modules/traitsui/default.nix
+++ b/pkgs/development/python-modules/traitsui/default.nix
@@ -4,11 +4,11 @@
 
 buildPythonPackage rec {
   pname = "traitsui";
-  version = "6.1.3";
+  version = "7.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0kw1xy5ax6l0lzmk7pfzjw6qs0idv78k3118my7cbvw1n5iiff28";
+    sha256 = "1v1mhxi1jlnllylr3x7qpddzkc747ndyiav58aqnficflmcz6sg5";
   };
 
   propagatedBuildInputs = [ traits pyface six ];
