From: "Charlie Moog" <moogcharlie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coder: revert version
Date: Mon, 18 Sep 2023 20:19:16 +0000
Message-ID: <255964.patch.f1324d3902fc@nixpkgs.nixlore.dev>
In-Reply-To: <255964@nixpkgs.nixlore.dev>
References: <255964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255964/commits/f1324d3902fcef29428cd1ca7451ee7c9c4dd7e6
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index 5e07b8a5bae9..e00fd43b3a24 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -15,7 +15,7 @@
 
 buildGoModule rec {
   pname = "coder";
-  version = "2.1.5";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = pname;
