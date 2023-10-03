From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.types-aiobotocore-kinesis-video-archived-media: init at 2.6.0
Date: Tue, 03 Oct 2023 12:32:09 +0000
Message-ID: <258788.patch.f6a7de8b2040@nixpkgs.nixlore.dev>
In-Reply-To: <258788@nixpkgs.nixlore.dev>
References: <258788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258788/commits/f6a7de8b204021816df25220a75eb1be97b2de55
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-aiobotocore-packages/default.nix       | 2 ++
 pkgs/top-level/python-packages.nix                              | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
index 3d66c0193ed2..e360f79dfe1c 100644
--- a/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
+++ b/pkgs/development/python-modules/types-aiobotocore-packages/default.nix
@@ -398,5 +398,7 @@ rec {
 
   types-aiobotocore-kinesis = buildTypesAiobotocorePackage "kinesis" "2.6.0" "sha256-n5u7dzAnZ7YRGIC2qyynlsALR7tONulc0ZmimW+xotk=";
 
+  types-aiobotocore-kinesis-video-archived-media = buildTypesAiobotocorePackage "kinesis-video-archived-media" "2.6.0" "sha256-mjY7GbQ20pzL38tQMoluJISpaxk/IreluvmX7XsLfTg=";
+
   types-aiobotocore-xray = buildTypesAiobotocorePackage "xray" "2.6.0" "sha256-DPirH1s636ZW6VKyD4wMiJEfM+u9NknH0ODLQagaLrs=";
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d4b2546a835..b545a0dfd495 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14499,6 +14499,8 @@ self: super: with self; {
 
     types-aiobotocore-kinesis
 
+    types-aiobotocore-kinesis-video-archived-media
+
     types-aiobotocore-xray
 
   ;
