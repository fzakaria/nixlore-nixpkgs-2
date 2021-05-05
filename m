From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:37:22 +0000
Message-ID: <121780.rc626488817@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.042028278029@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.042028278029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626488817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -191,7 +191,7 @@ stdenv.mkDerivation rec {
>      description = "C library of programming buildings blocks";
>      homepage    = "https://www.gtk.org/";
>      license     = licenses.lgpl21Plus;
> -    maintainers = with maintainers; [ lovek323 raskin worldofpeace ];
> +    maintainers = with maintainers; [ lovek323 raskin ];

```suggestion
    maintainers = teams.gnome.members ++ (with maintainers; [ lovek323 raskin ]);
```
