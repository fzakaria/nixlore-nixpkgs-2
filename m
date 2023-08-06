From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/ocaml-modules/sel/default.nix
Date: Sun, 06 Aug 2023 07:53:07 +0000
Message-ID: <247479.patch.84d3fc750284@nixpkgs.nixlore.dev>
In-Reply-To: <247479@nixpkgs.nixlore.dev>
References: <247479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247479/commits/84d3fc7502842324d477ce0a67de49f1bc8f2c07
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/sel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/sel/default.nix b/pkgs/development/ocaml-modules/sel/default.nix
index 83580995eb67..348421f53912 100644
--- a/pkgs/development/ocaml-modules/sel/default.nix
+++ b/pkgs/development/ocaml-modules/sel/default.nix
@@ -4,6 +4,8 @@ buildDunePackage rec {
   pname = "sel";
   version = "0.4.0";
 
+  minimalOCamlVersion = "4.07";
+
   src = fetchurl {
     url = "https://github.com/gares/sel/releases/download/v${version}/sel-${version}.tbz";
     hash = "sha256-Sp0eSeKyFmMvOQrebqLKP+HbHQB0D0eAmEjDzxnFL1I=";
