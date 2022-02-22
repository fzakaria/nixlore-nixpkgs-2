From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zellij: Sort arguments according to usage
Date: Tue, 22 Feb 2022 16:40:13 +0000
Message-ID: <161393.patch.e3cda0cdfdb4@nixpkgs.nixlore.dev>
In-Reply-To: <161393@nixpkgs.nixlore.dev>
References: <161393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161393/commits/e3cda0cdfdb498ab5a783c04a2fbf3b656b31c19
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zellij/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
index 595a9f0650bf..20d338989cfd 100644
--- a/pkgs/tools/misc/zellij/default.nix
+++ b/pkgs/tools/misc/zellij/default.nix
@@ -6,10 +6,10 @@
 , pkg-config
 , libiconv
 , openssl
-, zellij
-, testVersion
 , DiskArbitration
 , Foundation
+, zellij
+, testVersion
 }:
 
 rustPlatform.buildRustPackage rec {
