From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsebcli: fix build, update botocore to match upstream
Date: Tue, 09 Aug 2022 10:51:41 +0000
Message-ID: <185768.patch.5d42df5739b9@nixpkgs.nixlore.dev>
In-Reply-To: <185768@nixpkgs.nixlore.dev>
References: <185768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185768/commits/5d42df5739b9172c627dcfaa14f7b16c121ed15b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/awsebcli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
index 961d8f9a9dbd..f3ebb7cc5dfc 100644
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ b/pkgs/tools/virtualization/awsebcli/default.nix
@@ -51,7 +51,7 @@ with localPython.pkgs; buildPythonApplication rec {
       --replace "six>=1.11.0,<1.15.0" "six==1.16.0" \
       --replace "requests>=2.20.1,<=2.26" "requests==2.28.1" \
       --replace "jmespath>=0.7.1,<1.0.0" "jmespath==1.0.1" \
-      --replace "botocore>1.23.41,<1.24.0" "botocore==1.27.31"
+      --replace "botocore>1.23.41,<1.24.0" "botocore>1.23.41,<1.27.49"
   '';
 
   buildInputs = [
