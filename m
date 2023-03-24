From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Fri, 24 Mar 2023 20:35:17 +0000
Message-ID: <222939.rc1148028650@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1148026400@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1148026400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148028650
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +        ProtectHome = true;
> +        PrivateTmp = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        User = "draupnir";
> +        Restart = "on-failure";
> +
> +        /* TODO: wait for #102397 to be resolved. Then load secrets from $CREDENTIALS_DIRECTORY+"/NAME"

This was based on the `mjolnir` service, so most likely.
