From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babelfish: init at 0.1.3
Date: Sun, 10 Jan 2021 16:40:24 +0000
Message-ID: <108946.rc554591997@nixpkgs.nixlore.dev>
In-Reply-To: <108946.r564880308@nixpkgs.nixlore.dev>
References: <108946@nixpkgs.nixlore.dev> <108946.r564880308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108946#discussion_r554591997
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/babelfish.nix b/pkgs/shells/fish/plugins/babelfish.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {

The source of `babelfish` also includes a `babel.fish` file which I believe should be installed to `$out/share/fish/vendor_functions.d/` (to check).
