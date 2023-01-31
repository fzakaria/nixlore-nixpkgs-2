From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainers/teams: remove andir from rust
Date: Tue, 31 Jan 2023 02:22:46 +0000
Message-ID: <213697.patch.570199d332c5@nixpkgs.nixlore.dev>
In-Reply-To: <213697@nixpkgs.nixlore.dev>
References: <213697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213697/commits/570199d332c593954deb0365f4ba8375d2ac7e6e
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

andir removed himself as a maintainer treewide in
31e5b8dc2198eacec3e009e21fc8226486aa674e, but seemingly missed this entry.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index cd01244827f1..49ddf1f10be8 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -698,7 +698,6 @@ with lib.maintainers; {
 
   rust = {
     members = [
-      andir
       figsoda
       lnl7
       mic92
