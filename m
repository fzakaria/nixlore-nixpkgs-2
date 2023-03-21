From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add containers.<name>.overlayMounts
Date: Tue, 21 Mar 2023 00:54:31 +0000
Message-ID: <148715.rc1142804961@nixpkgs.nixlore.dev>
In-Reply-To: <148715.patch.460f8a5236b1@nixpkgs.nixlore.dev>
References: <148715@nixpkgs.nixlore.dev> <148715.patch.460f8a5236b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148715#discussion_r1142804961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -671,6 +710,21 @@ in
> [...]
> +                              isReadOnly = false; };
> +                }
> +              '';
> +
> +              description =
> +                lib.mdDoc ''
> +                  see --overlay=, --overlay-ro= at {manpage}`systemd-nspawn(1)`
> +                '';

```suggestion
              description = lib.mdDoc "see --overlay=, --overlay-ro= at {manpage}`systemd-nspawn(1)`";
```
