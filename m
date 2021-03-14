From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] added top level call
Date: Sun, 14 Mar 2021 17:54:49 +0000
Message-ID: <116334.patch.c85c1494e645@nixpkgs.nixlore.dev>
In-Reply-To: <116334@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334/commits/c85c1494e64545a2bd8fcfa12a8c12c085457157
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f881a85ccac..96f453d9ef93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -168,6 +168,8 @@ in
   buildFHSUserEnvChroot = callPackage ../build-support/build-fhs-userenv { };
   buildFHSUserEnvBubblewrap = callPackage ../build-support/build-fhs-userenv-bubblewrap { };
 
+  grakn = callPackage ../servers/grakn/grakn.nix {};
+
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
