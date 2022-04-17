From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] sdrangel: 6.20.2 -> 6.20.3
Date: Sun, 17 Apr 2022 16:52:11 +0000
Message-ID: <169078.patch.86e319fc41c1@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/86e319fc41c1658d63a36b8abe5f9b59b135c283
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index 11931b05c385..898b25caf249 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -45,13 +45,13 @@
 
 mkDerivation rec {
   pname = "sdrangel";
-  version = "6.20.2";
+  version = "6.20.3";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     rev = "v${version}";
-    sha256 = "sha256-4RvOXC4I0njkMQqYiQODtJB2bYfw6Kt6z3Ek63BOVYg=";
+    sha256 = "sha256-Ma1XB1F+0TcDy9/NhiaBajewFCn/7yMRhgx9GI1+VWk=";
     fetchSubmodules = false;
   };
 
