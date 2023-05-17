From: "kpe" <kpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bcompare version bump to 4.4.6.27348
Date: Wed, 17 May 2023 22:11:13 +0000
Message-ID: <232504.patch.e80db3e11f4c@nixpkgs.nixlore.dev>
In-Reply-To: <232504@nixpkgs.nixlore.dev>
References: <232504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232504/commits/e80db3e11f4c6af6559bdc07293c7debf9da245c
X-GitHub-Login: kpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/bcompare/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
index 015fca96182b..01175fd98c60 100644
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ b/pkgs/applications/version-management/bcompare/default.nix
@@ -4,19 +4,19 @@
 
 let
   pname = "bcompare";
-  version = "4.4.4.27058";
+  version = "4.4.6.27348";
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchurl {
-      url = "https://www.scootersoftware.com/${pname}-${version}_amd64.deb";
-      sha256 = "sha256-8wJzCCfekr/mrDJCDgoIqMRz21wWjfp5c5sPavZma3g=";
+      url = "https://www.scootersoftware.com/files/${pname}-${version}_amd64.deb";
+      hash = "sha256-PdriIn6eh1maESAAGBI+wgc6JVg85ZTZz9gB/+RiDK0=";
     };
 
     x86_64-darwin = fetchurl {
-      url = "https://www.scootersoftware.com/BCompareOSX-${version}.zip";
-      sha256 = "sha256-UopkyKHvbIZb9rNAJ+l3dEmOX33lQwakNypWCgYDT04=";
+      url = "https://www.scootersoftware.com/files/BCompareOSX-${version}.zip";
+      hash = "sha256-HORBhCRyaDwvij79wEkL0q749CLT7ZUuIxm8TTOxkck=";
     };
 
     aarch64-darwin = srcs.x86_64-darwin;
