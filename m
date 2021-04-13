From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butane: 0.10.0 -> 0.11.0
Date: Tue, 13 Apr 2021 17:01:04 +0000
Message-ID: <119327.rc612625467@nixpkgs.nixlore.dev>
In-Reply-To: <119327.patch.dfed0ea56094@nixpkgs.nixlore.dev>
References: <119327@nixpkgs.nixlore.dev> <119327.patch.dfed0ea56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119327#discussion_r612625467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -185,6 +185,7 @@ mapAliases ({
>    exfat-utils = exfat;                  # 2015-09-11
>    facette = throw "facette has been removed."; # added 2020-01-06
>    fast-neural-doodle = throw "fast-neural-doodle has been removed, as the upstream project has been abandoned"; # added 2020-03-28
> +  fedora-coreos-config-transpiler = throw "fedora-coreos-config-transpiler has been renamed to 'butane'."; # added 2021-04-13

```suggestion
  fedora-coreos-config-transpiler = butane; # added 2021-04-13
```
This would auto upgrade the package if the users have aliases enabled.
