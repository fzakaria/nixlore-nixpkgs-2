From: "Johann Dahm" <johannd@vulcan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add @jdahm as maintainer of python3Packages.devtools
Date: Sat, 10 Jul 2021 23:13:46 +0000
Message-ID: <129898.patch.f3cb27405c3a@nixpkgs.nixlore.dev>
In-Reply-To: <129898@nixpkgs.nixlore.dev>
References: <129898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129898/commits/f3cb27405c3add4cc0d01ac191fe1041d31af96e
X-GitHub-Login: jdahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ++++++
 pkgs/development/python-modules/devtools/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef102e3a7a3d..1df8fb0293a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4793,6 +4793,12 @@
     githubId = 1383440;
     name = "Jason Gilliland";
   };
+  jdahm = {
+    email = "johann.dahm@gmail.com";
+    github = "jdahm";
+    githubId = 68032;
+    name = "Johann Dahm";
+  };
   jdanek = {
     email = "jdanek@redhat.com";
     github = "jdanekrh";
diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
index 29a5234608bd..32050acfdf27 100644
--- a/pkgs/development/python-modules/devtools/default.nix
+++ b/pkgs/development/python-modules/devtools/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Python's missing debug print command and other development tools";
     homepage = "https://python-devtools.helpmanual.io/";
     license = licenses.mit;
+    maintainers = with maintainers; [ jdahm ];
   };
 }
