From: "Josh Barth" <josh@jkbarth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotnetCorePackages.{aspnetcore,net,sdk}_6_0: init at version 6.0.0
Date: Mon, 04 Oct 2021 22:10:24 +0000
Message-ID: <140542.patch.75e0ba9ab584@nixpkgs.nixlore.dev>
In-Reply-To: <140542@nixpkgs.nixlore.dev>
References: <140542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140542/commits/75e0ba9ab584859a49543077c82e6e3708f889ad
X-GitHub-Login: joshbarth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 89d7f4c7d922..31b6329b740d 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -134,4 +134,33 @@ rec {
       x86_64-darwin = "eca773f407314123fd5b2017f68520c0647651f53e546583c4145b596c230c42898b3e56355cd5ace76b793df4aca3cd7ff9142718c86eedeabbabb70b393d0e";
     };
   };
+
+  # v6.0.0
+
+  aspnetcore_6_0 = buildAspNetCore {
+    version = "6.0.0-rc.1.21452.15";
+    sha512 = {
+      x86_64-linux = "9072abaada96efca7761140de6e789d5fb79b59b6f94924806c62e56498d8412aa34b51d8bbba843ae1be52d3f0ed0e8194e01112889d50b589b29f1336f3598";
+      aarch64-linux = "9c52b365920b8fd6e819ce207018c967c8e3ffa9682da8374c113ae23fc8e63ce6a88d66fe55ccce94a4b7cd7e29fd3161c2bb5c72a136448c8cc6eb55889c97";
+      x86_64-darwin = "d813882a3144be33bbc5acfc2185d4ef033513e072dba918c2dc96395694b108b891a529ef8a203339e19f5da25fd747db65d2cec86d90c24a7e25e5c9b70ea2";
+    };
+  };
+
+  net_6_0 = buildNetCore {
+    version = "6.0.0-rc.1.21451.13";
+    sha512 = {
+      x86_64-linux = "6c101a93766747deddc97dd3ae9cbd0d0babc292dff2897006e1df8ad6af100aa74063d4961d73e67c82db66662f760cf83f510617559a2538210fc89694d9ea";
+      aarch64-linux = "a18ab20932e36820407058ada417941535cb51c0f6c68ff8830f43c9521fdd89f31553832522bad0918779e87387ef484d2e414c07923db4ad7deecbdcbc3a52";
+      x86_64-darwin = "09bd7620d335edac0c78a88d35dd55c53350df768debaad64ceb6c04d79cb056b8255b5a9b26bf13c6cdad26880905c0da64b7ec1582f525c5386a44d32e9dfd";
+    };
+  };
+
+  sdk_6_0 = buildNetCoreSdk {
+    version = "6.0.100-rc.1.21463.6";
+    sha512 = {
+      x86_64-linux = "a1d1de7950d0a7221abc4aa73221a5e7f5093a7aa2142ffb89691c3c1ff605c84574ff9375f83d3f16848b90245bc941f66b3d4b22ce6a4c9845f21bd1eb868e";
+      aarch64-linux = "d1ebb53cd36617a3e02dbb759a842d2f62ba70b71b528c31e7c76d5137b655865c570c8ad50a0f206264db836afe83e3fb42037bf80127d179cecb8f7b3f28e7";
+      x86_64-darwin = "d12ec4de477cf8d067b54799d179692c2397e7c68847eaec7d7941ca946868089e7b576939a7108ac323c0056176b12c32dee532f2361eba2b1c43c8e50a2525";
+    };
+  };
 }
