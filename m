From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 04 Jan 2023 00:26:38 +0000
Message-ID: <201562.rc1061053379@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054988332@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054988332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1061053379
X-GitHub-Login: Ma27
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

I don't see a reason to change this tbh.
