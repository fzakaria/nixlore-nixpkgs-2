From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Sat, 01 Oct 2022 20:50:35 +0000
Message-ID: <191201.rc985143387@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc972828483@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc972828483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r985143387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,103 @@
> [...]
> +    postgresPassword = mkOption {
> +      type = types.string;
> +      default = "";
> +      example = "password";
> +      description = ''
> +        Password for postgres admin.
> +      '';
> +    };

> What I use currently is `db-uri = "@/secrets/db-uri"` in the postgrest config, which makes PostgREST read the whole db URI from file; I don't think there's support right now for reading just the password from file though.

If thats easier to do than thats also fine to do.
