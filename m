From: "Roman Timushev" <rtimush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avro-cpp: use the default boost version
Date: Wed, 12 Jan 2022 17:35:21 +0000
Message-ID: <154784.patch.ae57528c2bb8@nixpkgs.nixlore.dev>
In-Reply-To: <154784@nixpkgs.nixlore.dev>
References: <154784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154784/commits/ae57528c2bb88739ee7434eb46fc7ef9e14ee56e
X-GitHub-Login: rtimush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44a9882f44b0..df7e1e44e7f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2077,7 +2077,7 @@ with pkgs;
 
   avro-c = callPackage ../development/libraries/avro-c { };
 
-  avro-cpp = callPackage ../development/libraries/avro-c++ { boost = boost160; };
+  avro-cpp = callPackage ../development/libraries/avro-c++ { };
 
   aws = callPackage ../tools/virtualization/aws { };
 
