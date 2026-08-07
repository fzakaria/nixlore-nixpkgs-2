From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] tensorman: fix version date
Date: Fri, 07 Aug 2026 01:27:00 +0000
Message-ID: <550063.patch.5b657ee7c6a5@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/5b657ee7c6a5b5007efeee4ab0c3151a7fcb4218
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pop-os/tensorman/commit/24fa3b2bb06a29708162ee474a733e9a227b1778 was made at 2024-07-24
---
 pkgs/by-name/te/tensorman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tensorman/package.nix b/pkgs/by-name/te/tensorman/package.nix
index 7be004c695fe..8275337a4f3b 100644
--- a/pkgs/by-name/te/tensorman/package.nix
+++ b/pkgs/by-name/te/tensorman/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "tensorman";
-  version = "0.1.0-unstable-2024-06-24";
+  version = "0.1.0-unstable-2024-07-24";
 
   src = fetchFromGitHub {
     owner = "pop-os";
