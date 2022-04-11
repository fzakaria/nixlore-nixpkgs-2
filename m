From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] faiss: comment on why swig4
Date: Mon, 11 Apr 2022 00:01:24 +0000
Message-ID: <168197.patch.13aaa027b5fa@nixpkgs.nixlore.dev>
In-Reply-To: <168197@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197/commits/13aaa027b5fa5d4fdbdaac7ae9eef2fe9ef97005
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 202243efcc47..7b35a721202b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34479,6 +34479,8 @@ with pkgs;
 
   faiss = callPackage ../development/libraries/science/math/faiss {
     pythonPackages = python3Packages;
+    # faiss wants the "-doxygen" option
+    # available only since swig4
     swig = swig4;
   };
 
