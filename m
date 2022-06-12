From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngpaste: init at 0.2.3
Date: Sun, 12 Jun 2022 20:25:21 +0000
Message-ID: <161288.rc895229245@nixpkgs.nixlore.dev>
In-Reply-To: <161288.rc895086959@nixpkgs.nixlore.dev>
References: <161288@nixpkgs.nixlore.dev> <161288.rc895086959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161288#discussion_r895229245
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngpaste/default.nix b/pkgs/tools/graphics/pngpaste/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, darwin, ... }:

Had to add `AppKit` and `Cocoa`
