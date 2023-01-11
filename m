From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vdirsyncer: add aiohttp-oauthlib to dependencies
Date: Wed, 11 Jan 2023 17:05:33 +0000
Message-ID: <210233.patch.1480b0a441ee@nixpkgs.nixlore.dev>
In-Reply-To: <210233@nixpkgs.nixlore.dev>
References: <210233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210233/commits/1480b0a441eee7ac8b04ec10cc2716c73348154d
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the "google" storage work again after the upstream asyncio
refactor: https://github.com/pimutils/vdirsyncer/pull/906

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/development/python-modules/vdirsyncer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 0ddc9b988aae..c61ec16b87bb 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -13,6 +13,7 @@
 , pytest-subtesthack
 , setuptools-scm
 , aiostream
+, aiohttp-oauthlib
 , aiohttp
 , pytest-asyncio
 , trustme
@@ -49,6 +50,7 @@ buildPythonPackage rec {
     requests-toolbelt
     aiostream
     aiohttp
+    aiohttp-oauthlib
   ];
 
   nativeBuildInputs = [
