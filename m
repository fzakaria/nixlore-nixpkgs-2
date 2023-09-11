From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 11 Sep 2023 08:12:56 +0000
Message-ID: <241973.rc1321158677@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320740906@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320740906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1321158677
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -154,7 +197,108 @@ in {
> [...]
> +          description = lib.mdDoc ''
> +            The type of the listener, usually http.
> +          '';
> +        };
> +
> +        tls = mkOption {
> +          type = types.bool;
> +          default = true;

Done.
