From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dart: 2.18.4 -> 2.19.3
Date: Mon, 06 Mar 2023 20:19:04 +0000
Message-ID: <219875.patch.129ba32c486e@nixpkgs.nixlore.dev>
In-Reply-To: <219875@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875/commits/129ba32c486e404eb0cf162a050a932e54e1b099
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dart.dev/guides/whats-new#january-25-2023-219--30-alpha-releases
---
 pkgs/development/interpreters/dart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index d01a0d1aac53..71b19ff3e22d 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchurl
 , unzip
-, version ? "2.18.0"
+, version ? "2.19.3"
 , sources ? let
     base = "https://storage.googleapis.com/dart-archive/channels";
     x86_64 = "x64";
@@ -10,7 +10,7 @@
     aarch64 = "arm64";
     # Make sure that if the user overrides version parameter they're
     # also need to override sources, to avoid mistakes
-    version = "2.18.0";
+    version = "2.19.3";
   in
   {
     "${version}-aarch64-darwin" = fetchurl {
