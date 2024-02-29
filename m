From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtlevcs: init at 0.6
Date: Thu, 29 Feb 2024 07:29:58 +0000
Message-ID: <257062.rc1507124270@nixpkgs.nixlore.dev>
In-Reply-To: <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev> <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062#discussion_r1507124270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # breaks gobject-introspection
> +  strictDeps = false;
> +
> +  meta = with lib; {
> +    description = "A graphical interface for version control intended to run on gnome and nautilus";
> +    homepage = "https://gitlab.gnome.org/philippun1/turtle";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ burniintree ];

```suggestion
    mainProgram = "turtle";
    maintainers = with maintainers; [ burniintree ];
```
