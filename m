From: "Jakobu5" <32122722+Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nyzme: update license
Date: Wed, 13 Oct 2021 10:01:42 +0000
Message-ID: <141480.patch.c752f145bc29@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/c752f145bc297e3e892f93ba70e50d4a365dba7c
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: applePrincess <appleprincess@appleprincess.io>
---
 pkgs/servers/web-apps/nzyme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
index 8c1319c0f4a8..eed20f8c4311 100644
--- a/pkgs/servers/web-apps/nzyme/default.nix
+++ b/pkgs/servers/web-apps/nzyme/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     meta = {
         homepage = "https://www.nzyme.org/";
         description = "A program to detect attacks against wireless networks";
-        license = stdenv.lib.licenses.sspl;
+        license = lib.licenses.sspl;
         maintainers = with lib.maintainers; [ jakobu5 ];
     };
 }
