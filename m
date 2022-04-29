From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.24.0 -> 1.24.1
Date: Fri, 29 Apr 2022 08:22:24 +0000
Message-ID: <170727.rc861568625@nixpkgs.nixlore.dev>
In-Reply-To: <170727.patch.8ecfb27b7395@nixpkgs.nixlore.dev>
References: <170727@nixpkgs.nixlore.dev> <170727.patch.8ecfb27b7395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170727#discussion_r861568625
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -1,21 +1,21 @@
>  { lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute2, procps }:
> -
> +let z = lib.fakeSha256; in

shouldn't have been commited
