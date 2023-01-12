From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/cluster/pv-migrate/default.nix
Date: Thu, 12 Jan 2023 15:28:10 +0000
Message-ID: <210373.patch.e61d160c61e3@nixpkgs.nixlore.dev>
In-Reply-To: <210373@nixpkgs.nixlore.dev>
References: <210373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210373/commits/e61d160c61e3e0dbe02321ed921cda402fef9001
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/pv-migrate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/pv-migrate/default.nix b/pkgs/applications/networking/cluster/pv-migrate/default.nix
index 844bff114f4c..e9880acdae9a 100644
--- a/pkgs/applications/networking/cluster/pv-migrate/default.nix
+++ b/pkgs/applications/networking/cluster/pv-migrate/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.date=$(date +%Y-%m-%d-%T)"
+    ldflags+=" -X main.date=1970-01-01-00:00:01"
   '';
 
   meta = with lib; {
