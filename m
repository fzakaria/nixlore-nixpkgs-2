From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.types-aiobotocore-es: init at 2.6.0
Date: Tue, 03 Oct 2023 12:31:11 +0000
Message-ID: <258788.patch.9cf18c8af444@nixpkgs.nixlore.dev>
In-Reply-To: <258788@nixpkgs.nixlore.dev>
References: <258788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258788/commits/9cf18c8af444dc26c65926efb66853dff140d6ef
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore-packages/default.nix       | 2 ++
 pkgs/top-level/python-packages.nix                              | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index 268d4972bbd3..a5209213df6c 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -282,5 +282,7 @@ rec {
 
   types-aiobotocore-entityresolution = buildTypesAiobotocorePackage "entityresolution" "2.6.0" "sha256-lFbcxmw7Le/rVVL70cOY/vEUShSRnsOdul+eI1jzX7Y=";
 
+  types-aiobotocore-es = buildTypesAiobotocorePackage "es" "2.6.0" "sha256-A/1kM0X4bKrPIXBpir9FuEkuYmUb/K06gfut6faGN0A=";
+
   types-aiobotocore-xray = buildTypesAiobotocorePackage "xray" "2.6.0" "sha256-DPirH1s636ZW6VKyD4wMiJEfM+u9NknH0ODLQagaLrs=";
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00e60921721a..5a96013074d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14383,6 +14383,8 @@ self: super: with self; {
 
     types-aiobotocore-entityresolution
 
+    types-aiobotocore-es
+
     types-aiobotocore-xray
 
   ;
