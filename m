From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Thu, 17 Dec 2020 03:27:36 +0000
Message-ID: <107077.rc544784819@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc544752736@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc544752736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r544784819
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPackages_1_45, cmake }:
> +rustPackages_1_45.rustPlatform.buildRustPackage rec {

[This reddit comment](https://www.reddit.com/r/rust_gamedev/comments/k0p6i3/amethyst_keeps_erroring/ge7lxn4/?utm_source=reddit&utm_medium=web2x&context=3) is the closest I came to finding a similar report. I'm not even sure what project the bug is in (unused? rustc? nixpkgs?) and don't want to find out.
