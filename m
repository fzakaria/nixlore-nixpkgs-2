From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fava: Add missing dependency
Date: Thu, 01 Apr 2021 08:08:19 +0000
Message-ID: <118211.patch.379fbd56dd97@nixpkgs.nixlore.dev>
In-Reply-To: <118211@nixpkgs.nixlore.dev>
References: <118211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118211/commits/379fbd56dd9742c10d7efc60fcbddc5f6d39bb7a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/office/fava/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index b070683e6f2a..eb9d1247f93b 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -27,6 +27,7 @@ buildPythonApplication rec {
       simplejson
       werkzeug
       jaraco_functools
+      setuptools_scm
     ];
 
   # CLI test expects fava on $PATH.  Not sure why static_url fails.
