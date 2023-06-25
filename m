From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-iris: 3.64.0 -> 3.67.0
Date: Sun, 25 Jun 2023 15:28:56 +0000
Message-ID: <239772.patch.bc9b04b80e4d@nixpkgs.nixlore.dev>
In-Reply-To: <239772@nixpkgs.nixlore.dev>
References: <239772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239772/commits/bc9b04b80e4d9502566237982ae7a3f8a72a9e1e
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/iris.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index 8008935f4657..2353e169cddd 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "Mopidy-Iris";
-  version = "3.64.0";
+  version = "3.67.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "062x73glhn1x4wgc7zmb9y3cq15d5grgqf5drdpbp6p3cgk4s2vc";
+    sha256 = "0knyyiq8l4v6q2jmwpq9fln89j5fi8fg0cpnc87lxn409zm3jvmh";
   };
 
   propagatedBuildInputs = [
