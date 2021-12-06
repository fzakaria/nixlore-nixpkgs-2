From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir: 1.12.3 -> 1.13.0
Date: Mon, 06 Dec 2021 16:49:13 +0000
Message-ID: <149064.patch.b52418b0ea87@nixpkgs.nixlore.dev>
In-Reply-To: <149064@nixpkgs.nixlore.dev>
References: <149064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149064/commits/b52418b0ea875ea736643c70eb8ebd140e0fdda9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.12.nix b/pkgs/development/interpreters/elixir/1.12.nix
index 0ea014e36d70..1ab5da1ca6ae 100644
--- a/pkgs/development/interpreters/elixir/1.12.nix
+++ b/pkgs/development/interpreters/elixir/1.12.nix
@@ -3,7 +3,7 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz
 mkDerivation {
-  version = "1.12.3";
-  sha256 = "sha256-Jo9ZC5cSBVpjVnGZ8tEIUKOhW9uvJM/h84+VcnrT0R0=";
+  version = "1.13.0";
+  sha256 = "sha256-HE3T+pwayH9pxBbsiF7lnaM1OckC1OZ/ndAKvWbqeeY=";
   minimumOTPVersion = "22";
 }
