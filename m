From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 14:26:04 +0000
Message-ID: <123896.rc642084220@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.b8448def21e5@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.b8448def21e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642084220
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/pantalaimon-options.nix b/nixos/modules/services/matrix/pantalaimon-options.nix
> @@ -0,0 +1,118 @@
> [...]
> +      description = ''
> +        Set the log level of the daemon.
> +      '';
> +    };
> +
> +    notifications = mkOption {
> +      type = types.bool;
> +      default = true;

If you decide to move the non-headless version to hm, this should be false by default I think.

Or this default should be dependent on the `headless` option
