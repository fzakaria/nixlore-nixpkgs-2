From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Thu, 30 Jun 2022 08:23:40 +0000
Message-ID: <179425.rc910747364@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc909675723@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc909675723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r910747364
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    port = mkOption {
> +      type = types.port;
> +      description = "Listen port for Phylactery.";
> +    };
> +
> +    library = mkOption {
> +      type = types.str;

Thanks, applied.
