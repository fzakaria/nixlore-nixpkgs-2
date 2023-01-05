From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] awsebcli: fixup, bump termcolor dependecy
Date: Thu, 05 Jan 2023 15:15:50 +0000
Message-ID: <209180.patch.109aabe2e804@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180/commits/109aabe2e804de94ef9ba8f32c86005de3b69b59
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/awsebcli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
index df6e76d63b8b..af784bce9817 100644
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ b/pkgs/tools/virtualization/awsebcli/default.nix
@@ -52,7 +52,7 @@ with localPython.pkgs; buildPythonApplication rec {
       --replace "botocore>1.23.41,<1.24.0" "botocore>1.23.41,<2" \
       --replace "pathspec==0.9.0" "pathspec>=0.10.0,<0.11.0" \
       --replace "colorama>=0.2.5,<0.4.4" "colorama>=0.2.5,<=0.4.6" \
-      --replace "termcolor == 1.1.0" "termcolor>=2.0.0,<2.1.0"
+      --replace "termcolor == 1.1.0" "termcolor>=2.0.0,<2.2.0"
   '';
 
   buildInputs = [
