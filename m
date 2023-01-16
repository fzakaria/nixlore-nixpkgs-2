From: "Iavael" <905853+iavael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myrepos: update to recent version
Date: Mon, 16 Jan 2023 14:50:25 +0000
Message-ID: <211097.patch.17994a9018ef@nixpkgs.nixlore.dev>
In-Reply-To: <211097@nixpkgs.nixlore.dev>
References: <211097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211097/commits/17994a9018efea65d713c3e10d45127789abbe17
X-GitHub-Login: iavael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/mr/default.nix b/pkgs/applications/version-management/mr/default.nix
index da882f1e359f..cb263ad245b8 100644
--- a/pkgs/applications/version-management/mr/default.nix
+++ b/pkgs/applications/version-management/mr/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation {
   pname = "mr";
-  version = "1.20180726";
+  version = "1.20230114";
 
   src = fetchgit {
     url = "git://myrepos.branchable.com/";
     # the repository moved its tags at least once
     # when updating please continue using the revision hash here
-    rev = "0ad7a17bb455de1fec3b2375c7aac72ab2a22ac4";
-    sha256 = "0jphw61plm8cgklja6hs639xhdvxgvjwbr6jpvjwpp7hc5gmhms5";
+    rev = "7196c47ed91ea188eed86c8da2eeddafee9cb2ed";
+    sha256 = "sha256-+R1wijdFRftsLUGVj37pmAzEfuj1gzcuuU3wdjREsLI=";
   };
 
   postPatch = ''
