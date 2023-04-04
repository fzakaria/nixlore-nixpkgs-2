From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for multiple devices in the gpsd daemon
Date: Tue, 04 Apr 2023 02:26:03 +0000
Message-ID: <224554.rc1156653318@nixpkgs.nixlore.dev>
In-Reply-To: <224554.rc1156594995@nixpkgs.nixlore.dev>
References: <224554@nixpkgs.nixlore.dev> <224554.rc1156594995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224554#discussion_r1156653318
X-GitHub-Login: pennae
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

there's nothing in the manual and the keyboard ate a `d`, but noogle found it (by prefix) anyway: https://noogle.dev/?selected=%22lib.modules.mkRemovedOptionModule%22&term=%22mkremove%22

can only recommend noogle for looking up docs :)
