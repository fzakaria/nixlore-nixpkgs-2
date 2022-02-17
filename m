From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Thu, 17 Feb 2022 13:24:07 +0000
Message-ID: <159546.rc809043998@nixpkgs.nixlore.dev>
In-Reply-To: <159546.rc809041199@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev> <159546.rc809041199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#discussion_r809043998
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -38,8 +38,8 @@ in {
>      services.pipewire.media-session = {
>        enable = mkOption {
>          type = types.bool;
> -        default = config.services.pipewire.enable;
> -        defaultText = literalExpression "config.services.pipewire.enable";
> +        default = false;

I'm honestly not sure. Maybe once Wireplumber gets some more testing?
