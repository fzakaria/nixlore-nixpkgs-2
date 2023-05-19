From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-shuttle: fix pname
Date: Fri, 19 May 2023 00:38:36 +0000
Message-ID: <232721.patch.54959604428b@nixpkgs.nixlore.dev>
In-Reply-To: <232721@nixpkgs.nixlore.dev>
References: <232721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232721/commits/54959604428b91087751d011b1ea18dbd65a05cf
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-shuttle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-shuttle/default.nix b/pkgs/development/tools/rust/cargo-shuttle/default.nix
index 6c5b4600e758..6be385c8fdff 100644
--- a/pkgs/development/tools/rust/cargo-shuttle/default.nix
+++ b/pkgs/development/tools/rust/cargo-shuttle/default.nix
@@ -12,7 +12,7 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "shuttle";
+  pname = "cargo-shuttle";
   version = "0.16.0";
 
   src = fetchFromGitHub {
