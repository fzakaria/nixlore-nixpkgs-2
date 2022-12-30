From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Fri, 30 Dec 2022 04:36:35 +0000
Message-ID: <208013.r1232877395@nixpkgs.nixlore.dev>
In-Reply-To: <208013@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#pullrequestreview-1232877395
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The link redirects to https://sites.google.com/site/openimageio/home but I think it is good to keep the current one in case upstream decides to move elsewhere. But it can be made https and similar to opencolorio.

```diff
--- a/pkgs/applications/graphics/openimageio/2.x.nix
+++ b/pkgs/applications/graphics/openimageio/2.x.nix
@@ -70 +70 @@ stdenv.mkDerivation rec {
-    homepage = "http://www.openimageio.org";
+    homepage = "https://openimageio.org";
```
