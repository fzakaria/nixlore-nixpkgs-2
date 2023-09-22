From: "Nadir Ishiguro" <nadir-yttrium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clifm: 1.13 -> 1.14.6
Date: Fri, 22 Sep 2023 18:41:59 +0000
Message-ID: <256744.patch.27b1030abc34@nixpkgs.nixlore.dev>
In-Reply-To: <256744@nixpkgs.nixlore.dev>
References: <256744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256744/commits/27b1030abc343159283a1d7b69da59e64f8eef0d
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 1.14.6 on GitHub: https://github.com/leo-arch/clifm/releases/tag/v1.14.6

Release 1.14.5 on GitHub: https://github.com/leo-arch/clifm/releases/tag/v1.14.5

Release 1.14 on GitHub: https://github.com/leo-arch/clifm/releases/tag/v1.14
---
 pkgs/applications/file-managers/clifm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/file-managers/clifm/default.nix b/pkgs/applications/file-managers/clifm/default.nix
index f07309a8ad80..37369ccdb206 100644
--- a/pkgs/applications/file-managers/clifm/default.nix
+++ b/pkgs/applications/file-managers/clifm/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "clifm";
-  version = "1.13";
+  version = "1.14.6";
 
   src = fetchFromGitHub {
     owner = "leo-arch";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Y9z3HT36Z1fwweOnniRgyNQX1cbrLSGGgB5UAxkq9mI=";
+    sha256 = "sha256-0EOG7BAZL3OPP2/qePNkljAa0/Qb3zwuJWz2P4l8GZc=";
   };
 
   buildInputs = [ libcap acl file readline ];
