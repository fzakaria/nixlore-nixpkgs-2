From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kooha: actually run installCheckPhase
Date: Sun, 13 Dec 2026 13:44:11 +0000
Message-ID: <601863.patch.ec80eeb84521@nixpkgs.nixlore.dev>
In-Reply-To: <601863@nixpkgs.nixlore.dev>
References: <601863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601863/commits/ec80eeb845210e544f9ede76e601afe11a0091d2
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ie930c27267d25bc326a71b3959cb2e026a6a6964
---
 pkgs/by-name/ko/kooha/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/kooha/package.nix b/pkgs/by-name/ko/kooha/package.nix
index 0052bd59d35c..6dc4fcb2acd1 100644
--- a/pkgs/by-name/ko/kooha/package.nix
+++ b/pkgs/by-name/ko/kooha/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
     pipewire
   ];
 
+  doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/kooha --help
   '';
