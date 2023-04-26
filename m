From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: 2.14.2 -> 2.14.4
Date: Wed, 26 Apr 2023 05:01:22 +0000
Message-ID: <228262.patch.59e2612b30bb@nixpkgs.nixlore.dev>
In-Reply-To: <228262@nixpkgs.nixlore.dev>
References: <228262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228262/commits/59e2612b30bb8e1e99be64d6a3b7affcd794bd2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 8f8e98ca6496..57cbc1786851 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -24,11 +24,11 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.14.2";
+  version = "2.14.4";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-R/DUtBJbWO26ZDWkfzfL5qGNpUWU0Y+BKVi7DLWNTmU=";
+    hash = "sha256-kLJgvCZJAdNfsfB1PytlCBP1TP5kdlQK+8ayXvVB7xQ=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
