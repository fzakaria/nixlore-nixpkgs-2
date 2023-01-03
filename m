From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] https://github.com/NixOS/nixpkgs/pull/208844#discussion_r1381145197
Date: Tue, 03 Jan 2023 04:56:54 +0000
Message-ID: <208844.patch.57cb2ad0f64c@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/57cb2ad0f64c535defc0361a9ded7beb8dd35ef8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eiwd/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ei/eiwd/package.nix b/pkgs/by-name/ei/eiwd/package.nix
index 03df45d9ce7c..16a8cd98f30b 100644
--- a/pkgs/by-name/ei/eiwd/package.nix
+++ b/pkgs/by-name/ei/eiwd/package.nix
@@ -40,8 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     docutils    # only for the man pages
   ];
 
-  buildInputs = [ ];
-
   checkInputs = [
     python3Packages.python
     (lib.getBin openssl)
