From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] perlPackages.Mojomysql: fix check phase
Date: Sun, 12 Jul 2020 06:12:53 +0000
Message-ID: <92976.patch.4ba0fe9c288d@nixpkgs.nixlore.dev>
In-Reply-To: <92976@nixpkgs.nixlore.dev>
References: <92976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92976/commits/4ba0fe9c288de8663fbea378cf0392c6fe4499ab
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 92adf5fe3fbe..3634d7889415 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12458,6 +12458,7 @@ let
       sha256 = "8695494db239e6bbec67cc686e15a60a3424b9f71af5e9936729dfd2be8a3530";
     };
     propagatedBuildInputs = [ DBDmysql Mojolicious SQLAbstract ];
+    buildInputs = [ TestDeep ];
     meta = {
       homepage = "https://github.com/jhthorsen/mojo-mysql";
       description = "Mojolicious and Async MySQL/MariaDB";
