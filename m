From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] perldevel: 5.37.0 -> 5.37.11
Date: Fri, 28 Apr 2023 15:11:00 +0000
Message-ID: <228745.patch.43d76867b894@nixpkgs.nixlore.dev>
In-Reply-To: <228745@nixpkgs.nixlore.dev>
References: <228745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228745/commits/43d76867b894ca1c2ec42775bff3d9f628ff84de
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index eb3ec85bf1ed..8eb32c80828c 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -77,8 +77,8 @@ in rec {
   perldevel = callPackage ./intepreter.nix {
     self = perldevel;
     perlAttr = "perldevel";
-    version = "5.37.0";
-    sha256 = "sha256-8RQO6gtH+WmghqzRafbqAH1MhKv/vJCcvysi7/+T9XI=";
+    version = "5.37.11";
+    sha256 = "sha256-omeBdAHHG6NprPJ3anl4xZZFNX1RZN2Gg4mk4AbDUHM=";
     inherit passthruFun;
   };
 }
