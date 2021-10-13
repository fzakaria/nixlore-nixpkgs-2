From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nzyme: remove maintainer
Date: Wed, 13 Oct 2021 10:01:37 +0000
Message-ID: <141480.patch.6338c6c1852d@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/6338c6c1852d30c49aca55542ff925b8a09c39ed
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nzyme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
index ee7b2bbe0e19..ae83ec591c70 100644
--- a/pkgs/servers/web-apps/nzyme/default.nix
+++ b/pkgs/servers/web-apps/nzyme/default.nix
@@ -21,6 +21,6 @@ stdenv.mkDerivation rec {
         homepage = "https://www.nzyme.org/";
         description = "A program to detect attacks against wireless networks";
         license = stdenv.lib.licenses.sspl;
-        maintainers = with lib.maintainers; [ jakobu5 ];
+        #maintainers = with lib.maintainers; [ jakobu5 ];
     };
 }
