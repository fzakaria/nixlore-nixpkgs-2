From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.24.2 -> 1.26.0
Date: Tue, 07 Jun 2022 08:50:40 +0000
Message-ID: <176670.rc890953019@nixpkgs.nixlore.dev>
In-Reply-To: <176670.rc890880460@nixpkgs.nixlore.dev>
References: <176670@nixpkgs.nixlore.dev> <176670.rc890880460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176670#discussion_r890953019
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -1,16 +1,17 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute2, procps }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute2
> +, procps }:

Sorry about that. Editor auto-formatted, and I missed it in the diff output :(
