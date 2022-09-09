From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oci-cli: relax oci constraint
Date: Fri, 09 Sep 2022 10:53:20 +0000
Message-ID: <190476.patch.ac66608eeb48@nixpkgs.nixlore.dev>
In-Reply-To: <190476@nixpkgs.nixlore.dev>
References: <190476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190476/commits/ac66608eeb485a4958e711f71be371ab69a531e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/oci-cli/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
index c1c6de5e5a75..2772bc49a457 100644
--- a/pkgs/tools/admin/oci-cli/default.nix
+++ b/pkgs/tools/admin/oci-cli/default.nix
@@ -67,7 +67,8 @@ buildPythonApplication rec {
       --replace "pyOpenSSL>=17.5.0,<=22.0.0" "pyOpenSSL" \
       --replace "PyYAML>=5.4,<6" "PyYAML" \
       --replace "prompt-toolkit==3.0.29" "prompt-toolkit" \
-      --replace "terminaltables==3.1.0" "terminaltables"
+      --replace "terminaltables==3.1.0" "terminaltables" \
+      --replace "oci==2.78.0" "oci"
   '';
 
   # https://github.com/oracle/oci-cli/issues/187
