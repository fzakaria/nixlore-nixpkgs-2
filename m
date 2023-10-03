From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.types-aiobotocore-frauddetector: init at 2.6.0
Date: Tue, 03 Oct 2023 12:31:21 +0000
Message-ID: <258788.patch.2a1f78b3b7c1@nixpkgs.nixlore.dev>
In-Reply-To: <258788@nixpkgs.nixlore.dev>
References: <258788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258788/commits/2a1f78b3b7c116efd678c0840625fc97cb318d24
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore-packages/default.nix       | 2 ++
 pkgs/top-level/python-packages.nix                              | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index ca442b09906a..1e96da638980 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -302,5 +302,7 @@ rec {
 
   types-aiobotocore-forecastquery = buildTypesAiobotocorePackage "forecastquery" "2.6.0" "sha256-rh53/1tmYyADrkUtQjrwrcEe78ji6II0yYnMQO38AOU=";
 
+  types-aiobotocore-frauddetector = buildTypesAiobotocorePackage "frauddetector" "2.6.0" "sha256-ICRkb+GIWginbc2LvsJTzBaEXDlwg+JOqWQwNRzu+CI=";
+
   types-aiobotocore-xray = buildTypesAiobotocorePackage "xray" "2.6.0" "sha256-DPirH1s636ZW6VKyD4wMiJEfM+u9NknH0ODLQagaLrs=";
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3211dcef336..f06988a316f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14403,6 +14403,8 @@ self: super: with self; {
 
     types-aiobotocore-forecastquery
 
+    types-aiobotocore-frauddetector
+
     types-aiobotocore-xray
 
   ;
