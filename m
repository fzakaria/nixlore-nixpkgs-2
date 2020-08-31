From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update Haskell package set to LTS 16.11 (plus other fixes)
Date: Mon, 31 Aug 2020 00:27:33 +0000
Message-ID: <96272.rc479836339@nixpkgs.nixlore.dev>
In-Reply-To: <96272.rc479835159@nixpkgs.nixlore.dev>
References: <96272@nixpkgs.nixlore.dev> <96272.rc479835159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96272#discussion_r479836339
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -106,11 +106,28 @@ in rec {
> [...]
>          (onFullSupported "nixos.tests.networking.scripted.vlan")
> +        (onFullSupported "nixos.tests.networking.networkd.bond")
> +        (onFullSupported "nixos.tests.networking.networkd.bridge")
> +        (onFullSupported "nixos.tests.networking.networkd.dhcpOneIf")
> +        (onFullSupported "nixos.tests.networking.networkd.dhcpSimple")
> +        (onFullSupported "nixos.tests.networking.networkd.link")
> +        (onFullSupported "nixos.tests.networking.networkd.loopback")
> +        (onFullSupported "nixos.tests.networking.networkd.macvlan")

Oh I see, you rebased `master` onto your branch rather than rebasing your branch onto `master`, thereby duplicating many commits.
