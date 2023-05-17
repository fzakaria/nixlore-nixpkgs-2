From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 4.3.breeze5.27.5
Date: Wed, 17 May 2023 14:34:38 +0000
Message-ID: <230625.rc1196622017@nixpkgs.nixlore.dev>
In-Reply-To: <230625.r1430857919@nixpkgs.nixlore.dev>
References: <230625@nixpkgs.nixlore.dev> <230625.r1430857919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230625#discussion_r1196622017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/klassy/default.nix b/pkgs/data/themes/klassy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    extra-cmake-modules
> +  ];
> +
> +  meta = with lib; {
> +    description = "Klassy (formerly ClassiK/ClassikStyles) is a highly customizable binary Window Decoration and Application Style plugin for recent versions of the KDE Plasma desktop";
> +    homepage = "https://github.com/paulmcauley/klassy";
> +    license = licenses.gpl2;
> +    maintainers = [maintainers.hikari];

```suggestion
    maintainers = [ maintainers.hikari ];
```
nit
