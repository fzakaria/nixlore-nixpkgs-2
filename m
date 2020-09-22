From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-slack: 2019-08-19 - 2020-09-22
Date: Tue, 22 Sep 2020 08:34:06 +0000
Message-ID: <98451.patch.c3fdf0282cbd@nixpkgs.nixlore.dev>
In-Reply-To: <98451@nixpkgs.nixlore.dev>
References: <98451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98451/commits/c3fdf0282cbde9a66214e293f677d71538424da0
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/purple-slack/default.nix                 | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
index 7d7abbd1eed6..5b3a1564aebf 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "purple-slack-unstable";
-  version = "2019-08-18";
+  version = "2020-09-22";
 
   src = fetchFromGitHub {
     owner = "dylex";
     repo = "slack-libpurple";
-    rev = "be97802c7fd0b611722d2f551756e2a2672f6084";
-    sha256 = "0l6hwnnv6zzszxkk0a3nli88w5gijvlc9qgkkai0sb4v4c504y5v";
+    rev = "2e9fa028224b02e29473b1b998fc1e5f487e79ec";
+    sha256 = "1sksqshiwldd32k8jmiflp2pcax31ym6rypr4qa4v5vdn907g80m";
   };
 
   nativeBuildInputs = [ pkgconfig ];
