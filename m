From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openjdk8: remove trailing whitespace
Date: Sat, 05 Mar 2022 15:01:05 +0000
Message-ID: <162902.patch.46ba52d71272@nixpkgs.nixlore.dev>
In-Reply-To: <162902@nixpkgs.nixlore.dev>
References: <162902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162902/commits/46ba52d71272de083cec5da313455bdb2899555c
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/8.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index 9d40406216f3..dae405ff3b2f 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -32,7 +32,6 @@ let
       rev = "jdk${version}";
       sha256 = "sha256-e39Yv+NDQG7z6fGmpKEnkKd5MoHZ50SXlq/Q7lzWcDA=";
     };
-
     outputs = [ "out" "jre" ];
 
     nativeBuildInputs = [ pkg-config lndir unzip ];
