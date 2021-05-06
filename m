From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 20:00:30 +0000
Message-ID: <121895.rc627725770@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627642202@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627642202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627725770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/6tunnel.nix b/nixos/tests/6tunnel.nix
> @@ -0,0 +1,41 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... } : {
> +  name = "6tunnel";
> +  meta.maintainers = with pkgs.lib.maintainers; [ ymarkus ];
> +
> +  nodes = {
> +
> +    client = { ... }: {
> +      networking.enableIPv6 = false;

Maybe @Mic92, @andersk, or @tfc know something about this?
