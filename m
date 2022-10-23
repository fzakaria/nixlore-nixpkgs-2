From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juju: 2.9.35 -> 3.0.2
Date: Sun, 23 Oct 2022 19:08:25 +0000
Message-ID: <197414.patch.aecff9f06122@nixpkgs.nixlore.dev>
In-Reply-To: <197414@nixpkgs.nixlore.dev>
References: <197414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197414/commits/aecff9f06122bd64ea016258c1a5832c49cbe7ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/juju/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/juju/default.nix b/pkgs/applications/networking/juju/default.nix
index 22ea41ec4343..8e54ecd4233d 100644
--- a/pkgs/applications/networking/juju/default.nix
+++ b/pkgs/applications/networking/juju/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "juju";
-  version = "2.9.35";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "juju";
     repo = "juju";
     rev = "juju-${version}";
-    sha256 = "sha256-tRuT4freMDtFjmZuBV9WD9jQFUat8QAias5d+AN7IVo=";
+    sha256 = "sha256-MZZ4xZpZM/DCc2FFti84E3DZMKOCy2YKZlTnz6FxSOo=";
   };
 
-  vendorSha256 = "sha256-2MevXSjjwXDjmiMhiZyv45a3OgDrliVcvHbXGRIOu1s=";
+  vendorSha256 = "sha256-y9ZcsPY7yKA2Ls72Z3hP3wSOh01y7ZKrebEmxIFhxhU=";
 
   # Disable tests because it attempts to use a mongodb instance
   doCheck = false;
