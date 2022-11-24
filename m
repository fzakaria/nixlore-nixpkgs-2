From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Thu, 24 Nov 2022 20:33:40 +0000
Message-ID: <201081.rc1031811945@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974224@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1031811945
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +    };
> +    environment.etc."asusd/profile.conf" = {
> +      source = profileConfigFile;
> +      mode = "0644";
> +    };
> +    environment.etc."asusd/asusd-ledmodes.toml" = {
> +      source = ledModesConfigFile;
> +      mode = "0644";

You definitely can't.
