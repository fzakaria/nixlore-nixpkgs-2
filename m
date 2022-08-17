From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update pkgs/servers/matrix-hebbot/default.nix
Date: Wed, 17 Aug 2022 22:05:42 +0000
Message-ID: <187178.patch.7ddf1b3207e4@nixpkgs.nixlore.dev>
In-Reply-To: <187178@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178/commits/7ddf1b3207e469ddc3a53605396f82b2fd154eaf
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/matrix-hebbot/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index 6bc6dc8ff8c1..a43dc93ed1ce 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -8,8 +8,7 @@
 , openssl
 , autoconf
 , automake
-, withSecurity ? true
-, Security # darwin Security.framework
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
