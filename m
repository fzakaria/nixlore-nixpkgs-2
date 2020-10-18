From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.sdk_5_0: 5.0.100-rc.1.20452.10 -> 5.0.100-rc.2.20479.15
Date: Sun, 18 Oct 2020 18:35:05 +0000
Message-ID: <101018.patch.62e82e14cfc3@nixpkgs.nixlore.dev>
In-Reply-To: <101018@nixpkgs.nixlore.dev>
References: <101018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101018/commits/62e82e14cfc33475c2f1ea66e6dc80eaf551e55b
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index b4d6a0933e9a..11a6f828c194 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -106,11 +106,11 @@ rec {
   # v5.0.0
 
   sdk_5_0 = buildNetCoreSdk {
-    version = "5.0.100-rc.1.20452.10";
+    version = "5.0.100-rc.2.20479.15";
     sha512 = {
-      x86_64-linux = "d7e709dacc4bb188c2380060d24bfb5b791240dc33af8499fb4a31e1885a9377dad1d1ebc76847432ea67d5e4ac832a31679dc293e09fa6dade28f5fbbe4db9b";
-      aarch64-linux = "2d04890c71e845d1eb08f5dfbbb9c93024d7a52fb1cc3fd50bd51bc6bd44e455c5c82abc8f04eef23bd012984ae5f86143c600ceb49c4c733935d95d5b68785f";
-      x86_64-darwin = "06bb40273071f3dd1e84ebf58abc7798795d5f1ac298f24bf7109d1597fd52ff31bcbf2b81f86d91d37ae293678d07f8da0469d7cbd318d19a8d718b6629dcac";
+      x86_64-linux = "1if75vg949zk5h7i800iq6wwjca12pvafr12gl81bq469n2wbbwryavz182kl7mshccq43g85vhs43bqwhx1vk7amljff65vqy081g7";
+      aarch64-linux = "2zhvxgwr692qgdpqy0ql85p5wzzw3w4jmi19dljbn4jd5rf3qyvy3k2nnvvzb2il5pnj16rlpmklyijmacxz477826dxi18qfr4kaqs";
+      x86_64-darwin = "0fpd32b6byk1rfhyrrvnfsyg16z7n0kfy7xjbf2yjzpqa2fdw19yhyk9g935xm2dcg0w9ssfw4m0rl52qfgyyjirp9a9iqggbahv9h5";
     };
   };
 }
