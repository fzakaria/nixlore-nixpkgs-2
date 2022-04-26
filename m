From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mysql-shell: remove unused testVersion from args
Date: Tue, 26 Apr 2022 08:06:19 +0000
Message-ID: <170385.patch.3a07bb6ae12e@nixpkgs.nixlore.dev>
In-Reply-To: <170385@nixpkgs.nixlore.dev>
References: <170385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170385/commits/3a07bb6ae12e73d6a99551e7ae0d45ff0ee61b03
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mysql-shell/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
index caa790e9fd49..c54cda1ad27d 100644
--- a/pkgs/development/tools/mysql-shell/default.nix
+++ b/pkgs/development/tools/mysql-shell/default.nix
@@ -31,7 +31,6 @@
 , CoreServices
 , developer_cmds
 , DarwinTools
-, testVersion
 , mysql-shell
 }:
 
