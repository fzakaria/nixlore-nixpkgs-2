From: "Joe" <55846624+rtldg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: add libuuid to nativeBuildInputs
Date: Sun, 14 Jun 2020 07:43:03 +0000
Message-ID: <90287.patch.4a8e36cc66cb@nixpkgs.nixlore.dev>
In-Reply-To: <90287@nixpkgs.nixlore.dev>
References: <90287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90287/commits/4a8e36cc66cbb265f857d55c0b0b3a0144bd4746
X-GitHub-Login: rtldg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libuuid.so.1 file can't be found and this allows the package builder to find it.
---
 pkgs/applications/networking/instant-messengers/discord/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
index 653da669d386..c2af3e4d3e7d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/base.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/base.nix
@@ -17,6 +17,7 @@ in stdenv.mkDerivation rec {
     autoPatchelfHook
     cups
     libdrm
+    libuuid
     libX11
     libXScrnSaver
     libXtst
