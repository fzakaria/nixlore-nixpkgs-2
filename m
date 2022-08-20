From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocaml-vdom: turn ojs into a propagatedBuildInput
Date: Sat, 20 Aug 2022 17:45:20 +0000
Message-ID: <187622.patch.72d6a0c2e86c@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622/commits/72d6a0c2e86c1c803d09637fcfd2512072239afb
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-vdom/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
index 373afbdf4bc4..67bbf4632caa 100644
--- a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
@@ -14,6 +14,9 @@ buildDunePackage rec {
   buildInputs = [
     js_of_ocaml-compiler
     gen_js_api
+  ];
+
+  propagatedBuildInputs = [
     ojs
   ];
 
