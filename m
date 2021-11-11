From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: 1.16.0 -> 1.16.1
Date: Thu, 11 Nov 2021 08:52:30 +0000
Message-ID: <145464.patch.34d9bf79064a@nixpkgs.nixlore.dev>
In-Reply-To: <145464@nixpkgs.nixlore.dev>
References: <145464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145464/commits/34d9bf79064a1a26ff39a1febad45bb4ca48759e
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wesnoth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index ce1753038346..265b193193e8 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wesnoth";
-  version = "1.16.0";
+  version = "1.16.1";
 
   src = fetchFromGitHub {
     rev = version;
     owner = "wesnoth";
     repo = "wesnoth";
-    sha256 = "sha256-9ZdITKGjCgVy/0CzaPO9+mlGvy/qWXwl4NSGRV7ySb0=";
+    sha256 = "sha256-eRegE+Q5dEtuT2XRKAK0sycRuK6sdSXKS6aLCsBDU8g=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
