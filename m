From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: enable tests
Date: Wed, 06 Apr 2022 15:14:39 +0000
Message-ID: <167548.patch.1d3e73f73a8d@nixpkgs.nixlore.dev>
In-Reply-To: <167548@nixpkgs.nixlore.dev>
References: <167548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167548/commits/1d3e73f73a8d02e9bea8746c8872f4f0cc050bcf
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index ee70413591d4..6825e6cbba80 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -28,8 +28,6 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  doCheck = false;
-
   ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=${src.rev}" ];
 
   wrapperPath = lib.makeBinPath (
