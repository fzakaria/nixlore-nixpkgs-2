From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: 2.10.0 -> 2.10.2
Date: Tue, 06 Oct 2020 07:05:43 +0000
Message-ID: <99701.patch.82d829d47b1a@nixpkgs.nixlore.dev>
In-Reply-To: <99701@nixpkgs.nixlore.dev>
References: <99701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99701/commits/82d829d47b1ad57ea1c7b878bcb466d4a16c0c8c
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index 58b2852baca3..f87dc812e0c0 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -7,14 +7,14 @@ rec {
   # for now.
   ansible_2_10 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
     pname = "ansible";
-    version = "2.10.0";
+    version = "2.10.2";
 
     # TODO: migrate to fetchurl, when release becomes available on releases.ansible.com
     src = fetchFromGitHub {
       owner = pname;
       repo = pname;
       rev = "v${version}";
-      sha256 = "0k9rs5ajx0chaq0xr1cj4x7fr5n8kd4y856miss6k01iv2m7yx42";
+      sha256 = "0bj6kvi0mqgm866iax5mxy1pza07ip827czh952qrklpnqnnw3vn";
     };
   }));
 
