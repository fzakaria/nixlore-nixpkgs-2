From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-rust-package: remove unused input
Date: Wed, 14 Jun 2023 23:28:39 +0000
Message-ID: <237848.patch.9a6ee48a3de1@nixpkgs.nixlore.dev>
In-Reply-To: <237848@nixpkgs.nixlore.dev>
References: <237848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237848/commits/9a6ee48a3de1a0623d4f6b79d53e99b2da1ad38f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index aa620132c1af..39d3eb8e6500 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -34,7 +34,6 @@
 , buildInputs ? []
 , nativeBuildInputs ? []
 , cargoUpdateHook ? ""
-, cargoDepsHook ? ""
 , buildType ? "release"
 , meta ? {}
 , cargoLock ? null
