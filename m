From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smatch: 20120924 -> 20200608
Date: Thu, 28 Oct 2021 22:11:00 +0000
Message-ID: <143485.patch.ee6845aa5cd9@nixpkgs.nixlore.dev>
In-Reply-To: <143485@nixpkgs.nixlore.dev>
References: <143485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143485/commits/ee6845aa5cd9eea59220650ac751641f59ce824c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/smatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
index 82a32504d73a..12189b6d0abe 100644
--- a/pkgs/development/tools/analysis/smatch/default.nix
+++ b/pkgs/development/tools/analysis/smatch/default.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation rec {
   pname = "smatch";
-  version = "20120924";
+  version = "20200608";
 
   src = fetchgit {
     url = "git://repo.or.cz/${pname}.git";
     rev = "23656e3e578b700cbf96d043f039e6341a3ba5b9";
-    sha256 = "0r43qi6vryqg450fj73yjwbb7gzcgx64rhrhb3r1m6a252srijiy";
+    sha256 = "sha256-PsqYtShCmRryWDDDTEx/7L+zFpd+HOlAIQ/7vE3Eg2Q=";
   };
 
   nativeBuildInputs = [ pkg-config ];
