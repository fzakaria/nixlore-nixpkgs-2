From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] [cpan2nix] perlPackages.DBDMariaDB: cleanup
Date: Tue, 06 Oct 2020 08:28:19 +0000
Message-ID: <99709.patch.ab6136ab4f2b@nixpkgs.nixlore.dev>
In-Reply-To: <99709@nixpkgs.nixlore.dev>
References: <99709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99709/commits/ab6136ab4f2bee0c305f7ec2b23a4b7f269bb0db
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 27abc929789d..5c03d1c3bd4a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5398,7 +5398,7 @@ let
       url = "mirror://cpan/authors/id/P/PA/PALI/DBD-MariaDB-1.21.tar.gz";
       sha256 = "068l4ybja5mmy89lwgzl9c1xs37f4fgvf7j7n8k4f78dg8rjp5zm";
     };
-    buildInputs = [ pkgs.mariadb-connector-c DevelChecklib TestDeep ];
+    buildInputs = [ pkgs.mariadb-connector-c DevelChecklib TestDeep TestDistManifest TestPod ];
     propagatedBuildInputs = [ DBI ];
     meta = {
       homepage = "https://github.com/gooddata/DBD-MariaDB";
