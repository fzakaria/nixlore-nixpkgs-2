From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] octoprint: miscellaneous maintenance
Date: Wed, 21 Oct 2020 07:22:22 +0000
Message-ID: <101238.rc509045453@nixpkgs.nixlore.dev>
In-Reply-To: <101238.patch.d6a1aff82026@nixpkgs.nixlore.dev>
References: <101238@nixpkgs.nixlore.dev> <101238.patch.d6a1aff82026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101238#discussion_r509045453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -13,132 +13,148 @@ self: super: let
> [...]
> -      license = licenses.gpl3;
> -      maintainers = with maintainers; [ abbradar ];
> +      description = "Displays 3D mesh of bed topography report";
> +      homepage = "https://github.com/jneilliii/OctoPrint-BedLevelVisualizer";
> +      license = licenses.agpl3;
> +      maintainers = with maintainers; [ lovesegfault ];
>      };
> +

```suggestion
    };
```

Edit: The diff should remove theextra new line but it is not really displaying that.
