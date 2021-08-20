From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRustPackage: remove unused parameter
Date: Fri, 20 Aug 2021 12:03:16 +0000
Message-ID: <134946.patch.3bdfca449103@nixpkgs.nixlore.dev>
In-Reply-To: <134946@nixpkgs.nixlore.dev>
References: <134946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134946/commits/3bdfca449103c4ba7fe42c1a47454f2b6ef9b753
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 58b91b88e80b..2eb45bcafa13 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -10,7 +10,6 @@
 , importCargoLock
 , rustPlatform
 , callPackage
-, remarshal
 , git
 , rust
 , rustc
