From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterbridge: 1.23.2 -> 1.24.0
Date: Sat, 12 Feb 2022 14:26:24 +0000
Message-ID: <159561.patch.cdb50f73d707@nixpkgs.nixlore.dev>
In-Reply-To: <159561@nixpkgs.nixlore.dev>
References: <159561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159561/commits/cdb50f73d7074d628f3a357c3e9135a0cbc3c23f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matterbridge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matterbridge/default.nix b/pkgs/servers/matterbridge/default.nix
index d0fde791291c..69254788e9db 100644
--- a/pkgs/servers/matterbridge/default.nix
+++ b/pkgs/servers/matterbridge/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "matterbridge";
-  version = "1.23.2";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "42wim";
     repo = pname;
     rev = "v${version}";
-    sha256 = "03fxq8dxkd5qiiw4zfsacdk2skg3apb4aw7k3wq0fv4n65hk25y3";
+    sha256 = "sha256-R9cxleMgmKdXWf5zAA6OnyZ6Y4gsthoBEyYUZFIHpzE=";
   };
 
   vendorSha256 = null;
