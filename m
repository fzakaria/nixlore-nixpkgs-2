From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: 1.14.17 -> 1.16.0
Date: Wed, 27 Oct 2021 07:45:36 +0000
Message-ID: <143084.patch.a25d54aae360@nixpkgs.nixlore.dev>
In-Reply-To: <143084@nixpkgs.nixlore.dev>
References: <143084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143084/commits/a25d54aae360fea4ee25565554c9a938a6327431
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wesnoth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index ae23cc799ceb..ce1753038346 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wesnoth";
-  version = "1.14.17";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     rev = version;
     owner = "wesnoth";
     repo = "wesnoth";
-    sha256 = "RZ38MbUaUjfajo9wXSfDt8NHBySC+ODlgZAPf2NPblc=";
+    sha256 = "sha256-9ZdITKGjCgVy/0CzaPO9+mlGvy/qWXwl4NSGRV7ySb0=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
