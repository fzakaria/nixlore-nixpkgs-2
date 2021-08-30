From: "staccato" <moveq@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add staccato
Date: Mon, 30 Aug 2021 17:46:04 +0000
Message-ID: <136209.patch.e02b80996920@nixpkgs.nixlore.dev>
In-Reply-To: <136209@nixpkgs.nixlore.dev>
References: <136209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136209/commits/e02b80996920d0bdf94813cd1da5cb258cb04513
X-GitHub-Login: braaandon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ++++++
 pkgs/development/python-modules/rstcheck/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 43968e4d80d8..c3f9fd88fe9d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10250,6 +10250,12 @@
     githubId = 8668915;
     name = "Stephane Schitter";
   };
+  staccato = {
+    name = "staccato";
+    email = "moveq@riseup.net";
+    github = "staccato";
+    githubId = 86573128;
+  };
   steell = {
     email = "steve@steellworks.com";
     github = "Steell";
diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index b1da54a2cb1e..d109a6cce747 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage rec {
     description = "Checks syntax of reStructuredText and code blocks nested within it";
     homepage = "https://github.com/myint/rstcheck";
     license = licenses.mit;
+    maintainers = with maintainers; [ staccato ];
   };
 }
