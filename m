From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides.nix: remove unnecessary attrs from previous commit
Date: Mon, 15 Aug 2022 08:05:37 +0000
Message-ID: <186761.patch.6d9a49098071@nixpkgs.nixlore.dev>
In-Reply-To: <186761@nixpkgs.nixlore.dev>
References: <186761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186761/commits/6d9a490980711d9501465fabc53c48bf41762d8f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have removed these before submitting https://github.com/NixOS/nixpkgs/pull/186748
---
 pkgs/build-support/rust/default-crate-overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index f6383af44e82..b4c08fd241e8 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -67,8 +67,6 @@ in
   };
 
   evdev-sys = attrs: {
-    LIBGIT2_SYS_USE_PKG_CONFIG = true;
-    nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libevdev ];
   };
 
