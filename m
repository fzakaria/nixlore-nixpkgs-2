From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ansible: 2.10.0 -> 2.10.7
Date: Fri, 02 Apr 2021 00:07:37 +0000
Message-ID: <118290.patch.22662001c0be@nixpkgs.nixlore.dev>
In-Reply-To: <118290@nixpkgs.nixlore.dev>
References: <118290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118290/commits/22662001c0bedd54ed3053b616d572991a543d4d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 2f2f5ce912b2..695312ba9204 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -7,14 +7,14 @@ rec {
   # for now.
   ansible_2_10 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
     pname = "ansible";
-    version = "2.10.0";
+    version = "2.10.7";
 
     # TODO: migrate to fetchurl, when release becomes available on releases.ansible.com
     src = fetchFromGitHub {
       owner = pname;
       repo = pname;
       rev = "v${version}";
-      sha256 = "0k9rs5ajx0chaq0xr1cj4x7fr5n8kd4y856miss6k01iv2m7yx42";
+      sha256 = "sha256-qDUc3mvsGmZHA2TCfKFJgGcB6e1pxlBP5Oc5QJjLzLA=";
     };
   }));
 
