From: "Ben Collins" <collins.ben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix reference to 1.78 that was left over
Date: Wed, 30 Mar 2022 17:46:52 +0000
Message-ID: <166445.patch.50559f519a54@nixpkgs.nixlore.dev>
In-Reply-To: <166445@nixpkgs.nixlore.dev>
References: <166445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166445/commits/50559f519a54a235e357f3e105245feb5fa152a5
X-GitHub-Login: TheBenCollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.78.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/1.78.nix b/pkgs/development/libraries/boost/1.78.nix
index c14aa9252046..6b74c5fae1bb 100644
--- a/pkgs/development/libraries/boost/1.78.nix
+++ b/pkgs/development/libraries/boost/1.78.nix
@@ -8,7 +8,7 @@ callPackage ./generic.nix (args // rec {
       "mirror://sourceforge/boost/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
       "https://dl.bintray.com/boostorg/release/${version}/source/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
     ];
-    # SHA256 from http://www.boost.org/users/history/version_1_77_0.html
+    # SHA256 from http://www.boost.org/users/history/version_1_78_0.html
     sha256 = "8681f175d4bdb26c52222665793eef08490d7758529330f98d3b29dd0735bccc";
   };
 })
