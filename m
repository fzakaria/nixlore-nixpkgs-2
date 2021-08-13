From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.braintree: 4.10.0 -> 4.11.0
Date: Fri, 13 Aug 2021 16:51:43 +0000
Message-ID: <133790.patch.3790a093835e@nixpkgs.nixlore.dev>
In-Reply-To: <133790@nixpkgs.nixlore.dev>
References: <133790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133790/commits/3790a093835ee6bb068304a7f2f2ee4a583d1f38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/braintree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/braintree/default.nix b/pkgs/development/python-modules/braintree/default.nix
index 6d64def54ab6..eccb1e0bc36d 100644
--- a/pkgs/development/python-modules/braintree/default.nix
+++ b/pkgs/development/python-modules/braintree/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "braintree";
-  version = "4.10.0";
+  version = "4.11.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f934a329c7a2b3f7058d5c733cc95da694f66afb5a789162ec701ba4d26a0d90";
+    sha256 = "85eacc5a191a8c472744900814c42fdb4677167bb60725a8795518fd501ce7a2";
   };
 
   propagatedBuildInputs = [ requests ];
