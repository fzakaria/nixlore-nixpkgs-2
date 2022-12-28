From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epr: 2.3.0b -> 2.4.13
Date: Wed, 28 Dec 2022 21:21:36 +0000
Message-ID: <208156.patch.525822791274@nixpkgs.nixlore.dev>
In-Reply-To: <208156@nixpkgs.nixlore.dev>
References: <208156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208156/commits/5258227912742278849d4e28005dd3518aca3050
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/epr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/epr/default.nix b/pkgs/applications/misc/epr/default.nix
index 478422a1c5c8..20b2b4ba8d90 100644
--- a/pkgs/applications/misc/epr/default.nix
+++ b/pkgs/applications/misc/epr/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "epr";
-  version = "2.3.0b";
+  version = "2.4.13";
 
   src = fetchFromGitHub {
     owner = "wustho";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1a6md3015284hzmx0sby5kl59p7lwv73sq7sid35vrr15zrl0aw7";
+    sha256 = "sha256-1qsqYlqGlCRhl7HINrcTDt5bGlb7g5PmaERylT+UvEg=";
   };
 
   meta = with lib; {
