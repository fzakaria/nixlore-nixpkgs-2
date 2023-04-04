From: "javbit" <javbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for multiple devices in the gpsd daemon
Date: Tue, 04 Apr 2023 02:16:34 +0000
Message-ID: <224554.rc1156646658@nixpkgs.nixlore.dev>
In-Reply-To: <224554.rc1156594995@nixpkgs.nixlore.dev>
References: <224554@nixpkgs.nixlore.dev> <224554.rc1156594995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224554#discussion_r1156646658
X-GitHub-Login: javbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gpsd.nix b/nixos/modules/services/misc/gpsd.nix
> @@ -33,6 +31,17 @@ in
> [...]
> +      devices = mkOption {
> +        type = types.listOf types.str;
> +        default = [ ];
> +        description = lib.mdDoc ''
> +          List of devices that `gpsd` should subscribe to.  Same format `device`.
> +          Overrides `device` option.
>          '';
>        };

> a release notes entry and a `mkRemoveOptionModule` notice about the change should be enough to do that.

@pennae Could you point me at some documentation for `mkRemoveOptionModule`?

I'm unable to find it [here](https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix) nor can I find it online or in the repo.

Thanks again!
