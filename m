From: "Connor Baker" <ConnorBaker01@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] z3: Remove unused fetchpatch
Date: Fri, 25 Mar 2022 02:59:39 +0000
Message-ID: <165730.patch.923fad863ca5@nixpkgs.nixlore.dev>
In-Reply-To: <165730@nixpkgs.nixlore.dev>
References: <165730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165730/commits/923fad863ca592af9170ae89abc8326119a9e790
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/z3/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index 6d1215334104..985df6a8f5f0 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , python
 , fixDarwinDylibNames
 , javaBindings ? false
