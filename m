From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] team-list.nix: remove members who did not join
Date: Mon, 18 Sep 2023 14:32:05 +0000
Message-ID: <255905.patch.4e2fcbf7ee70@nixpkgs.nixlore.dev>
In-Reply-To: <255905@nixpkgs.nixlore.dev>
References: <255905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255905/commits/4e2fcbf7ee7004690cc9e5a0e71e09cb27e3b8a7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qyliss confirmed this
Haven't seen ericson2314 do maint work on it, and he'd tell me if he wanted to.

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 maintainers/team-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index cbaf7082f530..86673fece431 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -651,9 +651,7 @@ with lib.maintainers; {
 
   module-system = {
     members = [
-      ericson2314
       infinisil
-      qyliss
       roberth
     ];
     scope = "Maintain Nixpkgs module system";
