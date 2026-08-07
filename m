From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] sycl-info: fix version date
Date: Fri, 07 Aug 2026 01:27:27 +0000
Message-ID: <550063.patch.15d40cc42280@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/15d40cc42280d0d1cfb614ad233cbaf7724c4a70
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/codeplaysoftware/sycl-info/commit/b47d498ee2d6b77ec21972de5882e8e12efecd6c was made at 2019-11-26
---
 pkgs/by-name/sy/sycl-info/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sycl-info/package.nix b/pkgs/by-name/sy/sycl-info/package.nix
index 97e45b3e8696..82d7b1472f7c 100644
--- a/pkgs/by-name/sy/sycl-info/package.nix
+++ b/pkgs/by-name/sy/sycl-info/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation {
   pname = "sycl-info";
-  version = "0-unstable-2019-11-19";
+  version = "0-unstable-2019-11-26";
 
   src = fetchFromGitHub {
     owner = "codeplaysoftware";
