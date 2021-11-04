From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: gecko 2.47.1 -> 2.47.2 and add tests
Date: Thu, 04 Nov 2021 22:19:08 +0000
Message-ID: <125118.rc743242176@nixpkgs.nixlore.dev>
In-Reply-To: <125118.rc743211824@nixpkgs.nixlore.dev>
References: <125118@nixpkgs.nixlore.dev> <125118.rc743211824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125118#discussion_r743242176
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
> @@ -0,0 +1,42 @@
> +{ system ? builtins.currentSystem, pkgs ? import ../.. {
> +  inherit system;
> +  config = { };
> +}, }:

It works in practice, but you're right that it's not needed.

Making a PR fixing that.
