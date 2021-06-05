From: "malte-v" <34393802+malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] senpai: mark version as unstable
Date: Sat, 05 Jun 2021 13:21:14 +0000
Message-ID: <125794.patch.eb25841297fd@nixpkgs.nixlore.dev>
In-Reply-To: <125794@nixpkgs.nixlore.dev>
References: <125794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125794/commits/eb25841297fd8082a61a2b7ef22ae7169bb1de63
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/irc/senpai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/senpai/default.nix b/pkgs/applications/networking/irc/senpai/default.nix
index bca7a55c0306..055dde66dcf1 100644
--- a/pkgs/applications/networking/irc/senpai/default.nix
+++ b/pkgs/applications/networking/irc/senpai/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "senpai";
-  version = "2021-05-27";
+  version = "unstable-2021-05-27";
 
   src = fetchFromSourcehut {
     owner = "~taiite";
