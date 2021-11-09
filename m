From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-icon-theme: init at 2021-11-09
Date: Tue, 09 Nov 2021 14:18:12 +0000
Message-ID: <145191.rc745658912@nixpkgs.nixlore.dev>
In-Reply-To: <145191.patch.09d0495b1e96@nixpkgs.nixlore.dev>
References: <145191@nixpkgs.nixlore.dev> <145191.patch.09d0495b1e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145191#discussion_r745658912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-icon-theme/default.nix b/pkgs/data/icons/vimix-icon-theme/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ gtk3 jdupes ];
> +
> +  propagatedBuildInputs = [ hicolor-icon-theme ];
> +
> +  dontDropIconThemeCache = true;
> +
> +  # These fixup steps are slow and unnecessary.

```suggestion
  # These fixup steps are slow and unnecessary for this package
```

I want to avoid that someone else copies this over and misses that a theme is different from a program.
