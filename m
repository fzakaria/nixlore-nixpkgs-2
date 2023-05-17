From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/code-server: add tests and more command line options
Date: Wed, 17 May 2023 14:43:24 +0000
Message-ID: <232360.rc1196634377@nixpkgs.nixlore.dev>
In-Reply-To: <232360.patch.2c95ebadf3d0@nixpkgs.nixlore.dev>
References: <232360@nixpkgs.nixlore.dev> <232360.patch.2c95ebadf3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232360#discussion_r1196634377
X-GitHub-Login: SuperSandro2000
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

We generally disable those unconditional and without an option because the upstream method of updating does not work for nixos most of the time anyway
