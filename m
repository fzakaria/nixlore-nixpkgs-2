From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] colima: update meta.description
Date: Wed, 29 Jun 2022 06:23:12 +0000
Message-ID: <179522.patch.70db46eb4e4a@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/70db46eb4e4ab232502ca0f19791c9eeca32875d
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: j-k <dev@j-k.io>
---
 pkgs/applications/virtualization/colima/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 1a15d5323769..ffe8aa9572dd 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -53,7 +53,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    description = "Container runtimes on MacOS with minimal setup";
+    description = "Container runtimes on MacOS (and Linux) with minimal setup";
     homepage = "https://github.com/abiosoft/colima";
     license = licenses.mit;
     maintainers = with maintainers; [ aaschmid tricktron ];
