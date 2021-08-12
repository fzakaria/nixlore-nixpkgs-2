From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] disfetch: more convenient way of using name/rev
Date: Thu, 12 Aug 2021 11:36:13 +0000
Message-ID: <133616.patch.50ea7288a375@nixpkgs.nixlore.dev>
In-Reply-To: <133616@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616/commits/50ea7288a375caf890e12a15dbebcbdbffba7d7e
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/profetch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
index 52211ee1c68a..13b680694010 100644
--- a/pkgs/tools/misc/profetch/default.nix
+++ b/pkgs/tools/misc/profetch/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "RustemB";
-    repo = "profetch";
-    rev = "v0.1.6";
+    repo = pname;
+    rev = version;
     sha256 = "1clh3l50wz6mlrw9kx0wh2bbhnz6bsksyh4ngz7givv4y3g9m702";
   };
 
