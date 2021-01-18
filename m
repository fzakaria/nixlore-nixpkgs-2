From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Mon, 18 Jan 2021 15:27:38 +0000
Message-ID: <109414.rc559643126@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc558620139@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc558620139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r559643126
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,187 @@
> [...]
> +        message = ''
> +          Galene needs both certFile and keyFile defined for encryption, or
> +          the insecure flag.
> +        '';
> +      }
> +    ];
> +
> +    systemd.tmpfiles.rules = [ ]

Hey, did you have the time to look at this ? Thanks !
