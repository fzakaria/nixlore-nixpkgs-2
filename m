From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.atlassian-python-api: 1.16.1 -> 1.17.5
Date: Tue, 29 Sep 2020 23:00:59 +0000
Message-ID: <99123.patch.a310bd6ce972@nixpkgs.nixlore.dev>
In-Reply-To: <99123@nixpkgs.nixlore.dev>
References: <99123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99123/commits/a310bd6ce9725293763677ee47895fc5cfcfb867
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atlassian-python-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
index 077a85589642..5161f85a4c10 100755
--- a/pkgs/development/python-modules/atlassian-python-api/default.nix
+++ b/pkgs/development/python-modules/atlassian-python-api/default.nix
@@ -16,11 +16,11 @@
 
 buildPythonPackage rec {
   pname = "atlassian-python-api";
-  version = "1.16.1";
+  version = "1.17.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b672131be7cc5e239c465909454542623c0aeb0a4d3b05e6a25ee9459959c11d";
+    sha256 = "cbd7941fa7e1eb6f63e12724277894350298745480297658da912e07234314cc";
   };
 
   checkInputs = [ pytestrunner pytest ];
