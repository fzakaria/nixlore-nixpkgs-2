From: "Mostly Void" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/sql/rqlite/default.nix
Date: Tue, 23 Aug 2022 06:06:31 +0000
Message-ID: <187962.patch.64f8e4d63938@nixpkgs.nixlore.dev>
In-Reply-To: <187962@nixpkgs.nixlore.dev>
References: <187962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187962/commits/64f8e4d639381d819464ac86d2f32478a131c8f6
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/sql/rqlite/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/rqlite/default.nix b/pkgs/servers/sql/rqlite/default.nix
index 35d0e4906ae2..713072953be2 100644
--- a/pkgs/servers/sql/rqlite/default.nix
+++ b/pkgs/servers/sql/rqlite/default.nix
@@ -21,6 +21,7 @@ buildGoModule rec {
   # Leaving other flags from https://github.com/rqlite/rqlite/blob/master/package.sh
   # since automatically retriving those is nontrivial and inessential
   ldflags = [
+    "-s" "-w"
     "-X github.com/rqlite/rqlite/cmd.Version=${src.rev}"
   ];
 
