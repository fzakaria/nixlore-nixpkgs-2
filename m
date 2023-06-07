From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] recoll: use catdvi
Date: Wed, 07 Jun 2023 20:45:18 +0000
Message-ID: <236519.patch.e2dd0e1c7b22@nixpkgs.nixlore.dev>
In-Reply-To: <236519@nixpkgs.nixlore.dev>
References: <236519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236519/commits/e2dd0e1c7b2279c40a0bfeb26b215cd257c353cb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds catdvi as a dependency of recoll.  According to the
comments in recoll, "dvitext no longer works".
---
 pkgs/applications/search/recoll/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 55d636b8651c..9bd47dd805b9 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -5,6 +5,7 @@
 , antiword
 , bison
 , catdoc
+, catdvi
 , chmlib
 , djvulibre
 , file
@@ -43,6 +44,7 @@ let filters = {
       awk = gawk;
       antiword = antiword;
       catppt = catdoc;
+      catdvi = catdvi;
       djvused = djvulibre;
       djvutxt = djvulibre;
       egrep = gnugrep;
