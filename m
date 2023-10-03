From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.types-aiobotocore-firehose: init at 2.6.0
Date: Tue, 03 Oct 2023 12:31:16 +0000
Message-ID: <258788.patch.99b9e4b5556b@nixpkgs.nixlore.dev>
In-Reply-To: <258788@nixpkgs.nixlore.dev>
References: <258788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258788/commits/99b9e4b5556bac52124cf7d76c87a29c7bd90725
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore-packages/default.nix       | 2 ++
 pkgs/top-level/python-packages.nix                              | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index f0c62ddb9ab3..ccfbfec90fc2 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -292,5 +292,7 @@ rec {
 
   types-aiobotocore-finspace-data = buildTypesAiobotocorePackage "finspace-data" "2.6.0" "sha256-2mAHrKw7Hur/nrVQpuRwGae5CumbjbQb4V9Z6NlsSmo=";
 
+  types-aiobotocore-firehose = buildTypesAiobotocorePackage "firehose" "2.6.0" "sha256-viWUrt2F0O1jVhkxK5G776A4r7d4jJJVI/5UsUS+cao=";
+
   types-aiobotocore-xray = buildTypesAiobotocorePackage "xray" "2.6.0" "sha256-DPirH1s636ZW6VKyD4wMiJEfM+u9NknH0ODLQagaLrs=";
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcb4f5816628..c87ff59a364a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14393,6 +14393,8 @@ self: super: with self; {
 
     types-aiobotocore-finspace-data
 
+    types-aiobotocore-firehose
+
     types-aiobotocore-xray
 
   ;
