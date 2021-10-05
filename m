From: "Niklas Thorne" <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnav: 0.10.0 -> 0.10.1-beta1
Date: Tue, 05 Oct 2021 10:04:25 +0000
Message-ID: <140591.patch.d2fddf876611@nixpkgs.nixlore.dev>
In-Reply-To: <140591@nixpkgs.nixlore.dev>
References: <140591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140591/commits/d2fddf8766116ad10142a964164b84433cde2e80
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/tstack/lnav/releases/tag/v0.10.1-beta1
---
 pkgs/tools/misc/lnav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/lnav/default.nix b/pkgs/tools/misc/lnav/default.nix
index 3cbfb2ad365a..f55bd06c151e 100644
--- a/pkgs/tools/misc/lnav/default.nix
+++ b/pkgs/tools/misc/lnav/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lnav";
-  version = "0.10.0";
+  version = "0.10.1-beta1";
 
   src = fetchFromGitHub {
     owner = "tstack";
     repo = "lnav";
     rev = "v${version}";
-    sha256 = "sha256-hAFyMypGC065aRgX2L4LdyFGpZ/LnX5SjA2iQv5Iuas=";
+    sha256 = "0fvclsdsj0lgjw8yr1pi9dix8fs825fc7zbabjhhpwvv6gg33ygb";
   };
 
   patches = [ ./0001-Forcefully-disable-docs-build.patch ];
