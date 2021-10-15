From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Fri, 15 Oct 2021 15:30:44 +0000
Message-ID: <140994.rc729922877@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.4917dab8ceb6@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.4917dab8ceb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r729922877
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iptables.nix b/nixos/tests/iptables.nix
> @@ -0,0 +1,14 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +let
> +  inherit (pkgs) iptables python310;
> +in
> +{
> +  name = "iptables";
> +
> +  machine = { ... }: { };

Can't this be omitted?
