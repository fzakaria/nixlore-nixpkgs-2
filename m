From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gmid: 1.8 -> 1.8.1
Date: Fri, 11 Feb 2022 09:04:18 +0000
Message-ID: <159180.patch.a1ec900eb9d8@nixpkgs.nixlore.dev>
In-Reply-To: <159180@nixpkgs.nixlore.dev>
References: <159180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159180/commits/a1ec900eb9d838446dfaf228f35ed17e72953fa7
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/gmid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
index 80b5fbda817b..67476476ebe0 100644
--- a/pkgs/servers/gemini/gmid/default.nix
+++ b/pkgs/servers/gemini/gmid/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gmid";
-  version = "1.8";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "omar-polo";
     repo = pname;
     rev = version;
-    sha256 = "sha256-CwJPaZefRDyn2fliOd9FnOLXq70HFu2RsUZhzWQdE3E";
+    sha256 = "sha256-LqFcwm6r4wF7kSnj8nOgaYTDOJVmB4jl1i5UmTI+skQ=";
   };
 
   nativeBuildInputs = [ bison ];
