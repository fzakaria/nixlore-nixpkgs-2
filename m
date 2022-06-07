From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.24.2 -> 1.26.0
Date: Tue, 07 Jun 2022 07:51:41 +0000
Message-ID: <176670.rc890880460@nixpkgs.nixlore.dev>
In-Reply-To: <176670.patch.05a5e731f871@nixpkgs.nixlore.dev>
References: <176670@nixpkgs.nixlore.dev> <176670.patch.05a5e731f871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176670#discussion_r890880460
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -1,16 +1,17 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute2, procps }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute2
> +, procps }:

Since there's no change here can this be put back on one line?
