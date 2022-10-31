From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add pip to propagatedBuildInputs
Date: Mon, 31 Oct 2022 08:02:11 +0000
Message-ID: <198756.patch.bc71cd391c5c@nixpkgs.nixlore.dev>
In-Reply-To: <198756@nixpkgs.nixlore.dev>
References: <198756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198756/commits/bc71cd391c5c4a170bf06d7e6d73763e14dfc8c4
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-lint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index f89ac1f122a8..6d721e1faa15 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -9,6 +9,7 @@
 , filelock
 , flaky
 , jsonschema
+, pip
 , pythonOlder
 , pytest
 , pytest-xdist
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     enrich
     filelock
     jsonschema
+    pip
     pytest # yes, this is an actual runtime dependency
     pyyaml
     rich
