From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: 2021.9.1 -> 2021.9.2
Date: Sun, 10 Oct 2021 00:52:39 +0000
Message-ID: <141149.patch.e7a771e4cf25@nixpkgs.nixlore.dev>
In-Reply-To: <141149@nixpkgs.nixlore.dev>
References: <141149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141149/commits/e7a771e4cf25fa3a34e5f721cb0b2b8cae9e9c43
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cloudflared/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index da7c5c815330..c959dd61bad0 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "cloudflared";
-  version = "2021.9.1";
+  version = "2021.9.2";
 
   src = fetchFromGitHub {
     owner  = "cloudflare";
     repo   = "cloudflared";
     rev    = version;
-    sha256 = "sha256-VekJq7d80hD8AybkpLq4+9yeeBkeLATr2iG5OFU/TFs=";
+    sha256 = "sha256-UAx3DY8d3I1g7DuNmBu4w+3NGUQqDdcScXdtq/VkpJ8=";
   };
 
   vendorSha256 = null;
