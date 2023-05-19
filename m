From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/code-server: add tests and more command line options
Date: Fri, 19 May 2023 14:28:24 +0000
Message-ID: <232360.rc1199030014@nixpkgs.nixlore.dev>
In-Reply-To: <232360.rc1196634377@nixpkgs.nixlore.dev>
References: <232360@nixpkgs.nixlore.dev> <232360.rc1196634377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232360#discussion_r1199030014
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -1,126 +1,237 @@
> [...]
> +        example = true;
> +        description = lib.mdDoc ''
> +          Disable update check.
> +          Without this flag, code-server checks every 6 hours against the latest github release and
> +          then notifies you once every week that a new release is available.
> +        '';
> +        type = lib.types.bool;
> +      };

I've set the `--disable-update-check` flag enabled by default.
