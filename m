From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Sat, 15 May 2021 12:46:07 +0000
Message-ID: <122822.rc632945174@nixpkgs.nixlore.dev>
In-Reply-To: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r632945174
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
> @@ -0,0 +1,135 @@
> [...]
> +        this settings will be set on the systemd service.
> +
> +        The available options can be found in
> +        <link xlink:href="https://github.com/electerious/Ackee/blob/v${pkgs.ackee.version}/docs/Options.md">the documentation</link>.
> +      '';
> +    };
> +
> +    settingsFile = mkOption {

Are there multiple credentials that can be provided to the application, or just the one? I think you should consider renaming this option to `environmentFile`.
