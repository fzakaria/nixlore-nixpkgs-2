From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:38:31 +0000
Message-ID: <121780.rc626489454@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.042028278029@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.042028278029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626489454
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -237,7 +237,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://www.gtk.org/";
>      license = licenses.lgpl2Plus;
> -    maintainers = with maintainers; [ raskin lethalman worldofpeace ];
> +    maintainers = with maintainers; [ raskin lethalman ];

```suggestion
    maintainers = teams.gnome.members ++ (with maintainers; [ raskin ]);
```
