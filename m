From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Tue, 15 Mar 2022 21:20:31 +0000
Message-ID: <164016.rc827425643@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r827425643
X-GitHub-Login: SuperSandro2000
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

That isn't the formatting that was used before. Lets keep that and only split things

https://github.com/NixOS/nixpkgs/pull/164016/files#diff-5ea4693beb4bdd8f7efcdd3204ceea67c86f59b3d1c28cde063ddf03e1d20fbfL188-L210
