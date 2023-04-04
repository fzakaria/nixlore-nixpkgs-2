From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: remove inactive maintainer from `golang`
Date: Tue, 04 Apr 2023 22:44:11 +0000
Message-ID: <224727.patch.6df1dd48a50c@nixpkgs.nixlore.dev>
In-Reply-To: <224727@nixpkgs.nixlore.dev>
References: <224727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224727/commits/6df1dd48a50c19f669a6c9b97eacecdc56a96b9f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasn't been active for a year
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 31a296790181..6facc725edfa 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -288,7 +288,6 @@ with lib.maintainers; {
 
   golang = {
     members = [
-      c00w
       kalbasit
       mic92
       zowoq
