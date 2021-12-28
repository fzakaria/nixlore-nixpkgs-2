From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vmTools/test: add missing backing format
Date: Tue, 28 Dec 2021 14:21:47 +0000
Message-ID: <152458.patch.37c5db5a2941@nixpkgs.nixlore.dev>
In-Reply-To: <152458@nixpkgs.nixlore.dev>
References: <152458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152458/commits/37c5db5a29417446db27cfc5371cae7179358915
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/test.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 886b319763e3..46a8e44cf7fa 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -19,6 +19,7 @@ with vmTools;
     name = "patchelf-rpm";
     src = patchelf.src;
     diskImage = diskImages.fedora27x86_64;
+    diskImageFormat = "qcow2";
   };
 
 
