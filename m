From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.adjusttext: add doCheck
Date: Sun, 12 Sep 2021 02:17:40 +0000
Message-ID: <137462.patch.5b1ce387db81@nixpkgs.nixlore.dev>
In-Reply-To: <137462@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462/commits/5b1ce387db813d0378a6f9c4e096ebf280a01bcc
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adjusttext/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/adjusttext/default.nix b/pkgs/development/python-modules/adjusttext/default.nix
index 5a1d3f936ec0..82613ffa52aa 100644
--- a/pkgs/development/python-modules/adjusttext/default.nix
+++ b/pkgs/development/python-modules/adjusttext/default.nix
@@ -18,6 +18,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ matplotlib numpy ];
 
+  # Project has no tests
+  doCheck = false;
+
   pythonImportsCheck = [ "adjustText" ];
 
   meta = with lib; {
