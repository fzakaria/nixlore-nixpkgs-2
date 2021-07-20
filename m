From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] virt-manager: Disable storage test
Date: Tue, 20 Jul 2021 15:53:34 +0000
Message-ID: <130805.patch.d0edb4a8abe3@nixpkgs.nixlore.dev>
In-Reply-To: <130805@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805/commits/d0edb4a8abe3d2c8ab903d8a5541ed296e7395a5
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-manager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 1d5044cd213d..73972deb2c8f 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -59,6 +59,7 @@ python3Packages.buildPythonApplication rec {
     "tests/test_cli.py"
     "tests/test_disk.py"
     "tests/test_checkprops.py"
+    "tests/test_storage.py"
   ]; # Error logs: https://gist.github.com/superherointj/fee040872beaafaaa19b8bf8f3ff0be5
 
   preCheck = ''
