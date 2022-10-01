From: "Curtis John" <admin@curtisrayjohn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] add build inputes in light of other changes
Date: Sat, 01 Oct 2022 22:48:12 +0000
Message-ID: <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995/commits/49eee631f4fb7c9ceed82926cf877d0e6790fa4f
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kns/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
index 0f1da6d96ec5..0f3e0d767783 100644
--- a/pkgs/applications/networking/cluster/kns/default.nix
+++ b/pkgs/applications/networking/cluster/kns/default.nix
@@ -13,6 +13,8 @@ stdenvNoCC.mkDerivation rec {
 
   strictDeps = true;
 
+  buildInputs = [ fzf kubectl ];
+
   installPhase = ''
     runHook preInstall
 
