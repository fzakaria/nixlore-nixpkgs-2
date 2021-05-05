From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:42:30 +0000
Message-ID: <121780.rc626491747@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.042028278029@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.042028278029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626491747
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
> @@ -88,6 +88,6 @@ stdenv.mkDerivation rec {
>      description = "Matrix group messaging app";
>      homepage = "https://gitlab.gnome.org/GNOME/fractal";
>      license = licenses.gpl3;
> -    maintainers = with maintainers; [ dtzWill worldofpeace ];
> +    maintainers = with maintainers; [ dtzWill ];

```suggestion
    maintainers = teams.gnome.members ++ (with maintainers; [ dtzWill ]);
```
