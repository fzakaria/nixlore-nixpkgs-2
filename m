From: "Yurii Matsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport: 8.0.6 -> 8.1.0
Date: Wed, 12 Jan 2022 08:49:47 +0000
Message-ID: <154717.patch.1662d6cef03c@nixpkgs.nixlore.dev>
In-Reply-To: <154717@nixpkgs.nixlore.dev>
References: <154717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154717/commits/1662d6cef03cca93cb8526050e6a4c7b203fedc6
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index b69355dfa7b4..8ea654dc9d3a 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -16,9 +16,9 @@ let
     owner = "gravitational";
     repo = "teleport";
     rev = "v${version}";
-    sha256 = "sha256-02Wsj2V7RNjKlkgAqj7IqyRGCxml8pw5h0vflqcGAB8=";
+    sha256 = "sha256-pE/Ejs2+lL2QVJpFcgRFM3sI6q4Wij6G6i71JqXZUUE=";
   };
-  version = "8.0.6";
+  version = "8.1.0";
 
   roleTester = rustPlatform.buildRustPackage {
     name = "teleport-roletester";
