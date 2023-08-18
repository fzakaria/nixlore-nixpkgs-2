From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-agent: init module from distrobuilder generator
Date: Fri, 18 Aug 2023 18:00:57 +0000
Message-ID: <248398.rc1298718570@nixpkgs.nixlore.dev>
In-Reply-To: <248398.patch.00d5b2882681@nixpkgs.nixlore.dev>
References: <248398@nixpkgs.nixlore.dev> <248398.patch.00d5b2882681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248398#discussion_r1298718570
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd-agent.nix b/nixos/modules/virtualisation/lxd-agent.nix
> @@ -0,0 +1,91 @@
> [...]
> +    umount "$PREFIX/.mnt"
> +    rmdir "$PREFIX/.mnt"
> +
> +    # Fix up permissions.
> +    chown -R root:root "$PREFIX"
> +  '';
> +in {
> +  meta.maintainers = with lib.maintainers; [adamcstephens];

```suggestion
  meta.maintainers = with lib.maintainers; [ adamcstephens ];
```
