From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 08:26:34 +0000
Message-ID: <216245.rc1130639353@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1130534773@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1130534773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130639353
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,59 @@
> [...]
> +        "suspend-then-hibernate.target"
> +      ];
> +      after = wantedBy ++ [ "dev-${cfg.device}.device" ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d /etc/linux-enable-ir-emitter 0755 root root - -"
> +    ];

I'll try to implement it.
