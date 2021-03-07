From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Sun, 07 Mar 2021 17:39:38 +0000
Message-ID: <115328.rc589063231@nixpkgs.nixlore.dev>
In-Reply-To: <115328.patch.adc939237f49@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev> <115328.patch.adc939237f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#discussion_r589063231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phppgadmin/default.nix b/pkgs/servers/web-apps/phppgadmin/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev    = "REL_7-13-0";
> +    sha256 = "13bnnidzp0q7c6jz7vcfamfi884h8q654n3x3f2b2clfpng0cc0v";
> +  };
> +
> +  phases = [
> +    "unpackPhase"
> +    "installPhase"
> +  ];

```suggestion
```

please disable phases you wish to not run instead.
