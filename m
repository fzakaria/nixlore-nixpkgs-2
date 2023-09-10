From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: fix eval
Date: Sun, 10 Sep 2023 11:59:20 +0000
Message-ID: <254387.patch.a50af49da0a3@nixpkgs.nixlore.dev>
In-Reply-To: <254387@nixpkgs.nixlore.dev>
References: <254387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254387/commits/a50af49da0a33eef0d86f6b6df9a7eb0650f32cd
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9e1567f8defa..8e92004148ba 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -297,7 +297,7 @@ with lib.maintainers; {
   flyingcircus = {
     # Verify additions by approval of an already existing member of the team.
     members = [
-      ctheune
+      theuni
       dpausp
       leona
     ];
