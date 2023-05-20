From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendylan: mark broken
Date: Sat, 20 May 2023 20:34:11 +0000
Message-ID: <233089.patch.3e7e852f453e@nixpkgs.nixlore.dev>
In-Reply-To: <233089@nixpkgs.nixlore.dev>
References: <233089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233089/commits/3e7e852f453e53312efe70efa8d0a57b3c20429f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last successful build was over 2 years ago.
---
 pkgs/development/compilers/opendylan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/opendylan/default.nix b/pkgs/development/compilers/opendylan/default.nix
index 283ee2dffe47..fa0f98ea7fd2 100644
--- a/pkgs/development/compilers/opendylan/default.nix
+++ b/pkgs/development/compilers/opendylan/default.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation {
     description = "A multi-paradigm functional and object-oriented programming language";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
+    broken = true; # last successful build 2020-12-11
   };
 }
