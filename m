From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babelfish: init at 0.1.3
Date: Sun, 10 Jan 2021 16:59:21 +0000
Message-ID: <108946.rc554594348@nixpkgs.nixlore.dev>
In-Reply-To: <108946.rc554591997@nixpkgs.nixlore.dev>
References: <108946@nixpkgs.nixlore.dev> <108946.rc554591997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108946#discussion_r554594348
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/babelfish.nix b/pkgs/shells/fish/plugins/babelfish.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {

I would not suggest we do that by default, since it overrides the `source` function. babel.fish is mostly a proof of concept and not something I'd suggest people actually use.

(I'm the creator of babelfish)
