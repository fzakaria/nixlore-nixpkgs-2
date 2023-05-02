From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] ocamlPackages.ocsigen-ppx-rpc: use Dune 3
Date: Tue, 02 May 2023 14:29:02 +0000
Message-ID: <229481.patch.19d59997ceb4@nixpkgs.nixlore.dev>
In-Reply-To: <229481@nixpkgs.nixlore.dev>
References: <229481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229481/commits/19d59997ceb422b503876cc0cbc17b5c9a0040be
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
index 0db40c254bd0..fdd6b91f19f1 100644
--- a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "ocsigen-ppx-rpc";
   version = "1.0";
 
+  duneVersion = "3";
+
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = pname;
