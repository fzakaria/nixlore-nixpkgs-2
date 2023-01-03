From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 03 Jan 2023 15:37:31 +0000
Message-ID: <201562.rc1060702885@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054988332@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054988332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1060702885
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      description = mdDoc ''
> +        Configuration to be written to the osqueryd JSON configuration file.
> +        To understand the configuration format, refer to https://osquery.readthedocs.io/en/stable/deployment/configuration/#configuration-components.
> +      '';
> +      example = {
> +        options.utc = false;
> +      };
> +      type = types.attrs;

I'm not sure I understand. I don't have a `with types` that brings `attrs` into scope. Is `with types; attrs` preferred over `types.attrs`?
