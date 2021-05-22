From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 03:06:10 +0000
Message-ID: <123896.rc637344936@nixpkgs.nixlore.dev>
In-Reply-To: <123896.r666146475@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.r666146475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637344936
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pantalaimon.nix b/nixos/modules/services/misc/pantalaimon.nix
> @@ -0,0 +1,173 @@
> [...]
> +            description = ''
> +              The address where the daemon will listen to client connections
> +              for this homeserver.
> +            '';
> +          };
> +
> +          listenPort = mkOption {
> +            type = types.int;

`types.port`
