From: "EvanPiro" <EvanPiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Thu, 02 Feb 2023 13:49:31 +0000
Message-ID: <191201.rc1094556597@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc1089526277@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc1089526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r1094556597
X-GitHub-Login: EvanPiro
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

@SuperSandro2000 do you know of any examples of doing this in `nixpkgs`? I'd like to have the password option be  consistent with other modules but am having trouble finding examples.
