From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.ipykernel: 6.10.0 -> 6.11.0
Date: Fri, 15 Apr 2022 01:53:34 +0000
Message-ID: <168737.patch.588b2f12c296@nixpkgs.nixlore.dev>
In-Reply-To: <168737@nixpkgs.nixlore.dev>
References: <168737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168737/commits/588b2f12c2962bcb7316370fad174050b68bfda0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipykernel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
index 499e23c3b64a..e406b2f3594b 100644
--- a/pkgs/development/python-modules/ipykernel/default.nix
+++ b/pkgs/development/python-modules/ipykernel/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "ipykernel";
-  version = "6.10.0";
+  version = "6.11.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-0cfZLa6l2bVaM+Uj1NF8Ca044N8XpODtL6XJfwfyALo=";
+    sha256 = "sha256-ZxJgRTHJYQDzJkQMEcsCPaJoGfLzS6nRyg+xY0AYNOg=";
   };
 
   # debugpy is optional, see https://github.com/ipython/ipykernel/pull/767
