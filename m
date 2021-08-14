From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add global and per-dataset permissions options
Date: Sat, 14 Aug 2021 17:13:11 +0000
Message-ID: <133716.rc688970384@nixpkgs.nixlore.dev>
In-Reply-To: <133716.rc688792361@nixpkgs.nixlore.dev>
References: <133716@nixpkgs.nixlore.dev> <133716.rc688792361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133716#discussion_r688970384
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -79,6 +79,29 @@ in
> [...]
> +        for available permissions.
> +      '';
> +    };
> +
> +    targetAllow = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "create" "mount" "receive" "rollback" ];
> +      example = [ "change-key" "compression" "create" "mount" "mountpoint" "receive" "rollback" ];

Done! I would appreciate if you could check if grammar is ok. I'm not good at English.
