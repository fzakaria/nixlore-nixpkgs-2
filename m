From: "Shane Sveller" <shane@sveller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erlang: 25.0.2 -> 25.0.3
Date: Fri, 15 Jul 2022 14:44:28 +0000
Message-ID: <181603.patch.3a6483f5ebd7@nixpkgs.nixlore.dev>
In-Reply-To: <181603@nixpkgs.nixlore.dev>
References: <181603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181603/commits/3a6483f5ebd7ef59c85c5ed15c9a81e31d844521
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.erlang.org/patches/otp-25.0.3
---
 pkgs/development/interpreters/erlang/R25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R25.nix b/pkgs/development/interpreters/erlang/R25.nix
index 4d56472baf55..381ea8d5c227 100644
--- a/pkgs/development/interpreters/erlang/R25.nix
+++ b/pkgs/development/interpreters/erlang/R25.nix
@@ -3,6 +3,6 @@
 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/erlang/otp/archive/OTP-${version}.tar.gz
 mkDerivation {
-  version = "25.0.2";
-  sha256 = "01jgmrskm04vdx560wry4xjy7xj57b82fhwyhn42hpv5k3dz4lp7";
+  version = "25.0.3";
+  sha256 = "0zchcm7gv52j30fq5p658h9c593ziirq09kkah6mpsvjfdsmvmgl";
 }
