From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eww: 0.3.0 -> 0.4.0
Date: Mon, 05 Sep 2022 13:22:45 +0000
Message-ID: <189854.patch.07caa11af6b2@nixpkgs.nixlore.dev>
In-Reply-To: <189854@nixpkgs.nixlore.dev>
References: <189854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189854/commits/07caa11af6b25384c412fc1073c978d0e9dd0fa1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/eww/Cargo.lock.patch | 8 +++-----
 pkgs/applications/window-managers/eww/default.nix      | 6 +++---
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/eww/Cargo.lock.patch b/pkgs/applications/window-managers/eww/Cargo.lock.patch
index 50241230bb42..571592b1d698 100644
--- a/pkgs/applications/window-managers/eww/Cargo.lock.patch
+++ b/pkgs/applications/window-managers/eww/Cargo.lock.patch
@@ -1,13 +1,11 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 9ae7ab9..c810728 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -403,7 +403,7 @@ dependencies = [
+@@ -406,7 +406,7 @@ dependencies = [
  
  [[package]]
  name = "eww"
--version = "0.2.0"
-+version = "0.3.0"
+-version = "0.3.0"
++version = "0.4.0"
  dependencies = [
   "anyhow",
   "bincode",
diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
index fe914f5a9823..6420b79072f0 100644
--- a/pkgs/applications/window-managers/eww/default.nix
+++ b/pkgs/applications/window-managers/eww/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "eww";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "elkowar";
     repo = pname;
     rev = "v${version}";
-    sha256 = "055il2b3k8x6mrrjin6vkajpksc40phcp4j1iq0pi8v3j7zsfk1a";
+    sha256 = "sha256-wzgWx3QxZvCAzRKLFmo/ru8hsIQsEDNeb4cPdlEyLxE=";
   };
 
-  cargoSha256 = "sha256-3hGA730g8E4rwQ9V0wSLUcAEmockXi+spwp50cgf0Mw=";
+  cargoSha256 = "sha256-9RfYDF31wFYylhZv53PJpZofyCdMiUiH/nhRB2Ni/Is=";
 
   cargoPatches = [ ./Cargo.lock.patch ];
 
