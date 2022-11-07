From: "ilmotta" <ilmotta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 07 Nov 2022 21:50:07 +0000
Message-ID: <193679.rc1015933030@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1015933030
X-GitHub-Login: ilmotta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,278 @@
> [...]
> +            type = types.int;
> +            default = 5052;
> +            description = mdDoc "Listening port of the JSON-RPC server.";
> +          };
> +        };
> +
> +        metrics = {
> +          enable = lib.mkEnableOption (mdDoc "Nim Waku node metrics endpoint");

[nit] Missing period at the end.
