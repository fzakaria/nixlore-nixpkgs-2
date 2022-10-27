From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Thu, 27 Oct 2022 22:07:51 +0000
Message-ID: <197613.rc1007420806@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1007420806
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,150 @@
> [...]
> +        default = null;
> +        example = "*.coder.example.com";
> +      };
> +
> +      postgresqlUrl = mkOption {
> +        type = types.nullOr types.str;
> +        description = lib.mdDoc ''
> +          Coder uses a PostgreSQL database to store users, workspace metadata, and other deployment information

All description should have trailing period.
