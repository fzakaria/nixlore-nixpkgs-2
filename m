From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cypress: 7.2.0 -> 7.3.0
Date: Tue, 27 Apr 2021 10:29:43 +0000
Message-ID: <120844.patch.85666ee3bbfb@nixpkgs.nixlore.dev>
In-Reply-To: <120844@nixpkgs.nixlore.dev>
References: <120844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120844/commits/85666ee3bbfb674d98cc65fc0ef4ada42bb22d10
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index 0baff50a5b54..97cd5b87261f 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cypress";
-  version = "7.2.0";
+  version = "7.3.0";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${version}/linux-x64/cypress.zip";
-    sha256 = "13a69fq7p9mclcdyph2idy79gwqdizfay9paxxmxz3m754c1b1wx";
+    sha256 = "158bpk4czfv2kkh1al1bb42jb0h3mbx9r72dk6crr2gg0bhabn8m";
   };
 
   passthru.updateScript = ./update.sh;
