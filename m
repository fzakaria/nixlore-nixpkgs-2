From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slstatus: update to unstable-2022-12-19
Date: Sun, 12 Feb 2023 17:54:13 +0000
Message-ID: <216032.patch.0def91019190@nixpkgs.nixlore.dev>
In-Reply-To: <216032@nixpkgs.nixlore.dev>
References: <216032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216032/commits/0def91019190f56700b684385284d25ffe7f20d6
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes from unstable-2019-02-16 are mostly cleanup (comments, README,
compiler warnings).
---
 pkgs/applications/misc/slstatus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
index 9c96cb2444b1..ef216a8c53e2 100644
--- a/pkgs/applications/misc/slstatus/default.nix
+++ b/pkgs/applications/misc/slstatus/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "slstatus";
-  version = "unstable-2019-02-16";
+  version = "unstable-2022-12-19";
 
   src = fetchgit {
     url = "https://git.suckless.org/slstatus";
-    rev = "b14e039639ed28005fbb8bddeb5b5fa0c93475ac";
-    sha256 = "0kayyhpmppybhwndxgabw48wsk9v8x9xdb05xrly9szkw3jbvgw4";
+    rev = "c919def84fd4f52f501548e5f7705b9d56dd1459";
+    hash = "sha256-nEIHIO8CAYdtX8GniO6GDEaHj7kEu81b05nCMVdr2SE=";
   };
 
   configFile = lib.optionalString (conf!=null) (writeText "config.def.h" conf);
