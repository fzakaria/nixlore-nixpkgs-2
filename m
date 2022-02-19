From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Sat, 19 Feb 2022 13:31:14 +0000
Message-ID: <159546.rc810491344@nixpkgs.nixlore.dev>
In-Reply-To: <159546.patch.e67dd381d336@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev> <159546.patch.e67dd381d336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#discussion_r810491344
X-GitHub-Login: pasqui23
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
> +        defaultText = literalExpression "false";

```suggestion
```
