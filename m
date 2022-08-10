From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: remove inactive maintainers from `golang`
Date: Wed, 10 Aug 2022 00:24:05 +0000
Message-ID: <185852.patch.29e7fcfbbf7a@nixpkgs.nixlore.dev>
In-Reply-To: <185852@nixpkgs.nixlore.dev>
References: <185852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185852/commits/29e7fcfbbf7a9a9c40a9285243f15f0bf66151bc
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3dda306cd165..86d297730ce3 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -256,12 +256,8 @@ with lib.maintainers; {
   golang = {
     members = [
       c00w
-      cstrahan
-      Frostman
       kalbasit
       mic92
-      orivej
-      rvolosatovs
       zowoq
     ];
     scope = "Maintain Golang compilers.";
