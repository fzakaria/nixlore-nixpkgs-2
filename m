From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] fixed tonelib-gfx
Date: Wed, 23 Jun 2021 14:46:44 +0000
Message-ID: <127919.patch.ea13087e4572@nixpkgs.nixlore.dev>
In-Reply-To: <127919@nixpkgs.nixlore.dev>
References: <127919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127919/commits/ea13087e4572474f43c6df2dc144caf148503645
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tonelib-gfx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index c57f0c7cc585..e105a01f6c17 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , dpkg
+, lib
 , autoPatchelfHook
 , fetchurl
 , gtk3
