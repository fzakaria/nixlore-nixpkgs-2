From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Thu, 17 Mar 2022 21:34:25 +0000
Message-ID: <164016.rc829530996@nixpkgs.nixlore.dev>
In-Reply-To: <164016.rc827425643@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.rc827425643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r829530996
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-user.nix b/nixos/modules/system/boot/systemd-user.nix
> @@ -0,0 +1,172 @@
> [...]
> +      "smartcard.target"
> +      "sockets.target"
> +      "sound.target"
> +      "systemd-exit.service"
> +      "timers.target"
> +      "xdg-desktop-autostart.target"
> +    ]
> +    ++ config.systemd.additionalUpstreamUserUnits;

I redid the commits to align them with the original formatting again :+1:
