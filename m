From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.avea: 1.5.1 -> 1.5.2
Date: Mon, 18 Jan 2021 01:54:22 +0000
Message-ID: <109683.patch.0421777f000c@nixpkgs.nixlore.dev>
In-Reply-To: <109683@nixpkgs.nixlore.dev>
References: <109683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109683/commits/0421777f000ca38a37852cb5934d6bada9e74a86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/avea/default.nix b/pkgs/development/python-modules/avea/default.nix
index 10674ca667df..64e0dc286330 100644
--- a/pkgs/development/python-modules/avea/default.nix
+++ b/pkgs/development/python-modules/avea/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "avea";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "k0rventen";
     repo = pname;
     rev = "v${version}";
-    sha256 = "13s21dnhbh10dd60xq2cklp5jyv46rpl3nivn1imcswp02930ihz";
+    sha256 = "1dirf0zdf4hb941w1dvh97vsvcy4h3w9r8jwdgr1ggmhdf9kfx4v";
   };
 
   propagatedBuildInputs = [
