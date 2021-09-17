From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fetchyarn: add ignore-scripts flags to improve reproducibility
Date: Fri, 17 Sep 2021 05:59:34 +0000
Message-ID: <138233.patch.a3efb2bb3622@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233/commits/a3efb2bb362225a736aedb156e72722c7e2e2af4
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchyarn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchyarn/default.nix b/pkgs/build-support/fetchyarn/default.nix
index b57924f08efc..e03f3edc0078 100644
--- a/pkgs/build-support/fetchyarn/default.nix
+++ b/pkgs/build-support/fetchyarn/default.nix
@@ -6,7 +6,7 @@
 , nodeModulesSha256
 , name ? "node_modules"
 , version
-, yarnFlags ? [ "--frozen-lockfile" "--production=false" "--verbose" "--check-files" ]
+, yarnFlags ? [ "--frozen-lockfile" "--production=false" "--verbose" "--check-files" "--ignore-scripts"]
 , patches ? [ ]
 , ...
 } @ args:
