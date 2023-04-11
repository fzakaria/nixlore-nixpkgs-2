From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Tue, 11 Apr 2023 23:11:07 +0000
Message-ID: <191201.rc1163413720@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc1089526277@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc1089526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r1163413720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,114 @@
> [...]
> +    postgresUser = mkOption {
> +      type = types.str;
> +      example = "root";
> +      description = mdDoc ''
> +        Username for postgres admin.
> +      '';
> +    };
> +    postgresPassword = mkOption {

for example ddclient does it or gitea
