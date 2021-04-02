From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ansible_2_8: 2.8.14 -> 2.8.19
Date: Fri, 02 Apr 2021 00:07:35 +0000
Message-ID: <118290.patch.487b7e956d65@nixpkgs.nixlore.dev>
In-Reply-To: <118290@nixpkgs.nixlore.dev>
References: <118290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118290/commits/487b7e956d659652571ebeae22a26c00a66d423d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 21ff23cc6eb0..2f2f5ce912b2 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -22,11 +22,11 @@ rec {
 
   ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible_2_9.overridePythonAttrs (old: rec {
     pname = "ansible";
-    version = "2.8.14";
+    version = "2.8.19";
 
     src = fetchurl {
       url = "https://releases.ansible.com/ansible/${pname}-${version}.tar.gz";
-      sha256 = "19ga0c9qs2b216qjg5k2yknz8ksjn8qskicqspg2d4b8x2nr1294";
+      sha256 = "sha256-3HXu4MIFl/rWVp0Q6KsNm6XmTzvkQDsGsWJ++rZjUgM=";
     };
   }));
 }
