From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] platformio: Provide dependencies for esp-idf
Date: Tue, 02 May 2023 11:10:14 +0000
Message-ID: <229461.patch.5a0ef30d4fd3@nixpkgs.nixlore.dev>
In-Reply-To: <229461@nixpkgs.nixlore.dev>
References: <229461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229461/commits/5a0ef30d4fd37c3042ea98739bdd8608183043ef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index e02e76e3ccce..49451f20dfa1 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -45,10 +45,16 @@ with python3.pkgs; buildPythonApplication rec {
     click
     click-completion
     colorama
+    cryptography
+    future
     git
+    idf-component-manager
+    kconfiglib
     lockfile
     marshmallow
+    pip
     pyelftools
+    pyparsing
     pyserial
     requests
     semantic-version
