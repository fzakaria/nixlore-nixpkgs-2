From: "malte-v" <34393802+malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] senpai: simplify man page installation
Date: Sat, 05 Jun 2021 13:21:15 +0000
Message-ID: <125794.patch.be367f89c06c@nixpkgs.nixlore.dev>
In-Reply-To: <125794@nixpkgs.nixlore.dev>
References: <125794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125794/commits/be367f89c06c001bbd0e90fd857db129b55c9faf
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/irc/senpai/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/senpai/default.nix b/pkgs/applications/networking/irc/senpai/default.nix
index 055dde66dcf1..81a984c84cd9 100644
--- a/pkgs/applications/networking/irc/senpai/default.nix
+++ b/pkgs/applications/networking/irc/senpai/default.nix
@@ -25,8 +25,7 @@ buildGoModule rec {
   postInstall = ''
     scdoc < doc/senpai.1.scd > doc/senpai.1
     scdoc < doc/senpai.5.scd > doc/senpai.5
-    installManPage doc/senpai.1
-    installManPage doc/senpai.5
+    installManPage doc/senpai.*
   '';
 
   meta = with lib; {
