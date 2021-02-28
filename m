From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sun, 28 Feb 2021 01:09:00 +0000
Message-ID: <114523.rc584213349@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584150580@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584213349
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,85 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +
> +# Required build tools
> +, bison
> +, flex

Nope, thanks :smile:! When I originally packaged it, they were required, but maybe it was just because I was building from the git sources, and now I'm using a release tarball: https://github.com/MetaDark/nur-packages/commit/3a80ae1f3e21ae2c6c980719a1f83a5dd2d3953a#diff-4e080b29ba712d25f8de1f6de6e7f91f88562eea78785e74b805e0ecc0d69a58
