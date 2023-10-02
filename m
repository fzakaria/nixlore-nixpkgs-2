From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgmodeler: 1.0.5 -> 1.1.0-alpha1
Date: Mon, 02 Oct 2023 18:35:21 +0000
Message-ID: <258628.patch.13c5ecadd924@nixpkgs.nixlore.dev>
In-Reply-To: <258628@nixpkgs.nixlore.dev>
References: <258628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258628/commits/13c5ecadd924efba521a93056469524118665ed5
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pgmodeler project released version 1.1.0-alpha1 on 2023-09-29.
After having used it for a few days, it seems stable to me and the
improvements and bug fixes proved useful to me.
---
 pkgs/applications/misc/pgmodeler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
index 87847e32f6cc..032548beafb1 100644
--- a/pkgs/applications/misc/pgmodeler/default.nix
+++ b/pkgs/applications/misc/pgmodeler/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pgmodeler";
-  version = "1.0.5";
+  version = "1.1.0-alpha1";
 
   src = fetchFromGitHub {
     owner = "pgmodeler";
     repo = "pgmodeler";
     rev = "v${version}";
-    sha256 = "sha256-Wl4MKsZhn5FKEhsezt+j8qpZs+KNHaQrWQ8x7y51MNE=";
+    sha256 = "sha256-gt4gbuORDjo9I9jvHxPmMUdqrxLERl/Qb9JTyZ3yuzs=";
   };
 
   nativeBuildInputs = [ pkg-config qmake wrapQtAppsHook ];
