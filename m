From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Sat, 19 Nov 2022 00:15:11 +0000
Message-ID: <201579.rc1026989042@nixpkgs.nixlore.dev>
In-Reply-To: <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1026989042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asphyxia-core.nix b/nixos/modules/services/games/asphyxia-core.nix
> @@ -0,0 +1,158 @@
> [...]
> +    sections = {};
> +  };
> +
> +  configIniFile = pkgs.writeText "config.ini" configAsIni;
> +
> +  configDir = pkgs.runCommand "createConfigDir" {} ''
> +    mkdir -p $out
> +    # create symlink to config file

```suggestion
```
that comment adds no value to the line below.
