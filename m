From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Sun, 14 Feb 2021 17:58:10 +0000
Message-ID: <113093.rc575842714@nixpkgs.nixlore.dev>
In-Reply-To: <113093.rc575771687@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev> <113093.rc575771687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#discussion_r575842714
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A driver for MacBook models 2018 and newer, which makes the keyboard, mouse and audio output work.";
> +    longDescription = ''
> +      A driver for MacBook models 2018 and newer, implementing the VHCI (required for mouse/keyboard/etc.) and audio functionality.
> +    '';
> +    homepage = "https://github.com/MCMrARM/mbp2018-bridge-drv";
> +    license = lib.licenses.gpl2;

The linux kernel is gpl2Only so its probably save to assume this module is too.
