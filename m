From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: add build machine protocol option
Date: Sat, 17 Sep 2022 21:26:53 +0000
Message-ID: <183076.rc973630260@nixpkgs.nixlore.dev>
In-Reply-To: <183076.patch.900ea488e5c1@nixpkgs.nixlore.dev>
References: <183076@nixpkgs.nixlore.dev> <183076.patch.900ea488e5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183076#discussion_r973630260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -228,6 +228,16 @@ in
>                  The hostname of the build machine.
>                '';
>              };
> +            protocol = mkOption {
> +              type = types.enum [ "ssh" "ssh-ng" ];
> +              default = "ssh";
> +              example = "ssh-ng";
> +              description = ''

```suggestion
              description = lib.mdDoc ''
```
