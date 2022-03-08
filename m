From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: remove Atemu from chia team
Date: Tue, 08 Mar 2022 13:28:03 +0000
Message-ID: <163322.patch.4be38339c817@nixpkgs.nixlore.dev>
In-Reply-To: <163322@nixpkgs.nixlore.dev>
References: <163322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163322/commits/4be38339c817266162de178c556bc899b3a36dab
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use chia and am not particularly familiar with the packaging either
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c586254d7096..1b4b2f8b6f60 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -64,7 +64,6 @@ with lib.maintainers; {
 
   chia = {
     members = [
-      atemu
       lourkeur
     ];
     scope = "Maintain the Chia blockchain and its dependencies";
