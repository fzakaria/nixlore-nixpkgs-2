From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 07 Nov 2023 04:10:14 +0000
Message-ID: <252057.rc1384348915@nixpkgs.nixlore.dev>
In-Reply-To: <252057.rc1384249086@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev> <252057.rc1384249086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#discussion_r1384348915
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/channel/default.nix b/lib/channel/default.nix
> @@ -0,0 +1,4 @@
> +{ lib }:
> +{
> +  latestKnownNixOSChannelInfo = lib.importJSON ./pin.json;

> the `nixpkgs-unstable` channel actually tracks _darwin_

Huh I don't think so? I don't see anything Darwin-specific for that channel anywhere in the Hydra setup.
