From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:11:44 +0000
Message-ID: <158412.rc800246636@nixpkgs.nixlore.dev>
In-Reply-To: <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev> <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#discussion_r800246636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -393,9 +397,12 @@ mapAliases ({
> [...]
>    gupnptools = gupnp-tools;  # added 2015-12-19
>    gutenberg = zola;  # added 2018-11-17
> +  gwtdragdrop = throw "gwtdragdrop was removed: abandoned by upstream"; # added 2022-02-06
> +  gwtwidgets = throw "gwtwidgets was removed: unmaintained"; # added 2022-02-06
>    hawkthorne = throw "hawkthorne has been removed because it depended on a broken version of love"; # added 2022-01-15
>    hal-flash = throw "hal-flash has been removed as Adobe Flash Player is now deprecated."; # added 2021-02-07
>    heimdalFull = heimdal; # added 2018-05-01
> +  heme = throw "heme has been removed: upstream is gone"; # added 2022-02-06

```suggestion
  gwtdragdrop = throw "gwtdragdrop has been removed because it is abandoned by upstream"; # added 2022-02-06
  gwtwidgets = throw "gwtwidgets has been removed because it is unmaintained"; # added 2022-02-06
  hawkthorne = throw "hawkthorne has been removed because it depended on a broken version of love"; # added 2022-01-15
  hal-flash = throw "hal-flash has been removed as Adobe Flash Player is now deprecated."; # added 2021-02-07
  heimdalFull = heimdal; # added 2018-05-01
  heme = throw "heme has been removed because upstream is gone"; # added 2022-02-06
```
