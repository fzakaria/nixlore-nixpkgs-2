From: "Moheeb Aljaroudi" <egoist@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oksh: 7.0 -> 7.1
Date: Fri, 10 Jun 2022 00:34:11 +0000
Message-ID: <177109.patch.1d8b8365a02e@nixpkgs.nixlore.dev>
In-Reply-To: <177109@nixpkgs.nixlore.dev>
References: <177109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177109/commits/1d8b8365a02efbf668311dc9db06cb98d49e7302
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oksh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/oksh/default.nix b/pkgs/shells/oksh/default.nix
index c56bd179c74f..79fc1e481c02 100644
--- a/pkgs/shells/oksh/default.nix
+++ b/pkgs/shells/oksh/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "oksh";
-  version = "7.0";
+  version = "7.1";
 
   src = fetchFromGitHub {
     owner = "ibara";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-076nD0aPps6n5qkR3LQJ6Kn2g3mkov+/M0qSvxNLZ6o=";
+    sha256 = "sha256-cRUL4JwwZ1Nfs9exzleEvJYCZz6knKbjnC9xeRMvClA=";
   };
 
   strictDeps = true;
