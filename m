From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 13 Nov 2022 22:22:27 +0000
Message-ID: <201081.rc1020973609@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1020973609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +  };
> +
> +  localAnimeConfig = {
> +    system = [ ];
> +    boot = [
> +      {
> +        ImageAnimation = {
> +          file = "${cfg.package}/usr/share/asusd/anime/custom/sonic-run.gif";

```suggestion
          file = "${cfg.package}/share/asusd/anime/custom/sonic-run.gif";
```
Can we drop this from the package?
