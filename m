From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Thu, 09 Jul 2020 07:49:59 +0000
Message-ID: <92220.rc452029355@nixpkgs.nixlore.dev>
In-Reply-To: <92220.rc451216233@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.rc451216233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r452029355
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/molly-brown/default.nix b/pkgs/servers/gemini/molly-brown/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildGoPackage , fetchgit, nixosTests }:
> +
> +buildGoPackage  rec {
> +  name = "molly-brown-unstable-${version}";
> +  version = "2020-07-06";

Fixed locally, and I've made a PR to go2nix.
