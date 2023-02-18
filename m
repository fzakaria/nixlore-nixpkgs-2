From: "Nicholas Sielicki" <git@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.asyncssh: unbroken on darwin
Date: Sat, 18 Feb 2023 19:27:12 +0000
Message-ID: <216996.patch.b391669506f3@nixpkgs.nixlore.dev>
In-Reply-To: <216996@nixpkgs.nixlore.dev>
References: <216996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216996/commits/b391669506f3d7fbb2c4bf859e85fc986ff956b0
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as broken via bulk commit: 65db3b1

Found to build, pass tests, and function properly on darwin-x86_64.

Signed-off-by: Nicholas Sielicki <git@opensource.nslick.com>
---
 pkgs/development/python-modules/asyncssh/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index 4165db53b128..a597c1bdf2c7 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -78,7 +78,6 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Asynchronous SSHv2 Python client and server library";
     homepage = "https://asyncssh.readthedocs.io/";
     changelog = "https://github.com/ronf/asyncssh/blob/v${version}/docs/changes.rst";
