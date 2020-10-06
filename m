From: "marco" <tanzi.marco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Elixir: 1.11.0 -> 1.11.1
Date: Tue, 06 Oct 2020 18:33:54 +0000
Message-ID: <99883.patch.6e0d3b659ccb@nixpkgs.nixlore.dev>
In-Reply-To: <99883@nixpkgs.nixlore.dev>
References: <99883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99883/commits/6e0d3b659ccb22bdd49a023fa4b2d023ac203846
X-GitHub-Login: mtanzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.11.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.11.nix b/pkgs/development/interpreters/elixir/1.11.nix
index c84968ae92a4..3dcd8c19ba84 100644
--- a/pkgs/development/interpreters/elixir/1.11.nix
+++ b/pkgs/development/interpreters/elixir/1.11.nix
@@ -3,7 +3,7 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz
 mkDerivation {
-  version = "1.11.0";
-  sha256 = "0mxckjdy2gbmymvbi1bf146nhmz4icvq6917g8nbyi1gaz5l8rn2";
+  version = "1.11.1";
+  sha256 = "0czyv98sq9drlvdwv3gw9vnhn8qa3va4xh5vdqpg7m6b93l1r3p1";
   minimumOTPVersion = "21";
 }
