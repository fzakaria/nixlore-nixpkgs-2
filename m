From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Pulse without pulseaudio
Date: Sat, 06 Jul 2024 14:31:54 +0000
Message-ID: <181350.rc1667375453@nixpkgs.nixlore.dev>
In-Reply-To: <181350.patch.f63c5d80039f@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev> <181350.patch.f63c5d80039f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350#discussion_r1667375453
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -94,6 +94,19 @@ in {
>          '';
>        };
>  
> +      available = mkOption {
> +        type = types.bool;
> +        default = cfg.enable;
> +        defaultText = lib.literalMD "Set to `true` by modules that implement PulseAudio when enabled.";
> +        description = lib.mdDoc ''

```suggestion
        description = ''
```
mdDoc is deprecated
