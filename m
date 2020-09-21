From: "Benjamin Livingood" <ben.livingood@workiva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence: 0.105 -> 0.108
Date: Mon, 21 Sep 2020 20:48:41 +0000
Message-ID: <98423.patch.1846d6578c58@nixpkgs.nixlore.dev>
In-Reply-To: <98423@nixpkgs.nixlore.dev>
References: <98423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98423/commits/1846d6578c58fb2b93819e641a890105677e1b29
X-GitHub-Login: benlivingood-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/telepresence/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index 285a3764e038..12646b9f9b96 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -3,7 +3,7 @@
 , iptables, bash }:
 
 let
-  sshuttle-telepresence = 
+  sshuttle-telepresence =
     let
       sshuttleTelepresenceRev = "32226ff14d98d58ccad2a699e10cdfa5d86d6269";
     in
@@ -22,13 +22,13 @@ let
       });
 in pythonPackages.buildPythonPackage rec {
   pname = "telepresence";
-  version = "0.105";
+  version = "0.108";
 
   src = fetchFromGitHub {
     owner = "telepresenceio";
     repo = "telepresence";
     rev = version;
-    sha256 = "0fccbd54ryd9rcbhfh5lx8qcc3kx3k9jads918rwnzwllqzjf7sg";
+    sha256 = "1bidsmxgw4dyx1pb1kxawpza78lw5f3g4l0ym0sqxlvwg6kjqi4f";
   };
 
   buildInputs = [ makeWrapper ];
