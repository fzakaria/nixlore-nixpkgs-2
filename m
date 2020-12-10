From: "kfollesdal" <kristoffer.follesdal@bkk.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumpver: 2020.1107 -> 2020.1108
Date: Thu, 10 Dec 2020 13:07:01 +0000
Message-ID: <106551.patch.909e8748e95d@nixpkgs.nixlore.dev>
In-Reply-To: <106551@nixpkgs.nixlore.dev>
References: <106551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106551/commits/909e8748e95de20c67cc53c8af2f164602d9b063
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/bumpver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/bumpver/default.nix b/pkgs/applications/version-management/bumpver/default.nix
index 6aa4bcc52bc3..ded8f7ba6993 100644
--- a/pkgs/applications/version-management/bumpver/default.nix
+++ b/pkgs/applications/version-management/bumpver/default.nix
@@ -2,11 +2,11 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "bumpver";
-  version = "2020.1107";
+  version = "2020.1108";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "75704333a8d1699e2cadcf1fcd3027a2cab6837ae343af10a61c6eef4e0313d7";
+    sha256 = "1bhbrq8fk8rsr78vq9xjz8v9lgv571va0nmg86dwmv6qnj6dymzm";
   };
 
   prePatch = ''
