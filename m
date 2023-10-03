From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.types-aiobotocore-iot-roborunner: init at 2.6.0
Date: Tue, 03 Oct 2023 12:31:46 +0000
Message-ID: <258788.patch.6798b06b3f30@nixpkgs.nixlore.dev>
In-Reply-To: <258788@nixpkgs.nixlore.dev>
References: <258788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258788/commits/6798b06b3f300ec9477611ea358e276de691afcc
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore-packages/default.nix       | 2 ++
 pkgs/top-level/python-packages.nix                              | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index 514a95f1a9d9..18313755bb9b 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -352,5 +352,7 @@ rec {
 
   types-aiobotocore-iot-jobs-data = buildTypesAiobotocorePackage "iot-jobs-data" "2.6.0" "sha256-IQRarMn1ZAh+kUG1I4Cyt/6WrIoby07g3qcSzpWUWWM=";
 
+  types-aiobotocore-iot-roborunner = buildTypesAiobotocorePackage "iot-roborunner" "2.6.0" "sha256-BFSV0lfXriD43UFXjdomHIQO60TjrYWmL6+htf9Z3mE=";
+
   types-aiobotocore-xray = buildTypesAiobotocorePackage "xray" "2.6.0" "sha256-DPirH1s636ZW6VKyD4wMiJEfM+u9NknH0ODLQagaLrs=";
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a60a741a5155..ba7c3764e77c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14453,6 +14453,8 @@ self: super: with self; {
 
     types-aiobotocore-iot-jobs-data
 
+    types-aiobotocore-iot-roborunner
+
     types-aiobotocore-xray
 
   ;
