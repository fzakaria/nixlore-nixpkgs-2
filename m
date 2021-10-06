From: "Cedric Corbiere" <cedric.corbiere@elitt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: fix the 2.0.8 version
Date: Wed, 06 Oct 2021 17:54:02 +0000
Message-ID: <140789.patch.6bd8854e3cc5@nixpkgs.nixlore.dev>
In-Reply-To: <140789@nixpkgs.nixlore.dev>
References: <140789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140789/commits/6bd8854e3cc576d79ee91a6a96cd960457354cb4
X-GitHub-Login: Korbik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2.0.8 version was pointing to 2.1.2 version
---
 pkgs/development/compilers/sbcl/2.0.8.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/2.0.8.nix b/pkgs/development/compilers/sbcl/2.0.8.nix
index 1784bf672b31..bbc171a8d986 100644
--- a/pkgs/development/compilers/sbcl/2.0.8.nix
+++ b/pkgs/development/compilers/sbcl/2.0.8.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "2.1.2";
-  sha256 = "sha256-t3EFUJOYVe1JWYxKAUSD7RILaZFliio7avpHcT3OTAs=";
+  version = "2.0.8";
+  sha256 = "1xwrwvps7drrpyw3wg5h3g2qajmkwqs9gz0fdw1ns9adp7vld390";
 }
