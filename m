From: "lutzmor" <moritz.lutz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix whitespaces
Date: Thu, 30 Dec 2021 15:09:45 +0000
Message-ID: <152723.patch.d56f2c07b8b8@nixpkgs.nixlore.dev>
In-Reply-To: <152723@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723/commits/d56f2c07b8b85c77b136bd7e72d9ad1aece4d5b0
X-GitHub-Login: lutzmor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/jetbrains-jdk/prebuild.nix       | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
index e243d4815c51..35d38d20aebf 100644
--- a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
@@ -22,17 +22,17 @@ openjdk11.overrideAttrs (oldAttrs: rec {
   meta = with lib; {
     description = "An OpenJDK fork to better support Jetbrains's products.";
     longDescription = ''
-     JetBrains Runtime is a runtime environment for running IntelliJ Platform
-     based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
-     based on OpenJDK project with some modifications. These modifications
-     include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
-     support, ligatures, some fixes for native crashes not presented in
-     official build, and other small enhancements.
+      JetBrains Runtime is a runtime environment for running IntelliJ Platform
+      based products on Windows, Mac OS X, and Linux. JetBrains Runtime is
+      based on OpenJDK project with some modifications. These modifications
+      include: Subpixel Anti-Aliasing, enhanced font rendering on Linux, HiDPI
+      support, ligatures, some fixes for native crashes not presented in
+      official build, and other small enhancements.
 
-     JetBrains Runtime is not a certified build of OpenJDK. Please, use at
-     your own risk.
+      JetBrains Runtime is not a certified build of OpenJDK. Please, use at
+      your own risk.
     '';
-    homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
+    homepage = "https://confßluence.jetbrains.com/display/JBR/JetBrains+Runtime";
     inherit (openjdk11.meta) license platforms mainProgram;
     maintainers = with maintainers; [ edwtjo petabyteboy ];
   };
