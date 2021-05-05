From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:40:32 +0000
Message-ID: <121780.rc626490572@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.042028278029@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.042028278029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626490572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -106,7 +106,7 @@ in stdenv.mkDerivation rec {
>      homepage = "https://wiki.gnome.org/Projects/NetworkManager";
>      description = "Network configuration and management tool";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ phreedom domenkozar obadz worldofpeace ];
> +    maintainers = with maintainers; [ phreedom domenkozar obadz ];

```suggestion
    maintainers = teams.freedesktop.members ++ (with maintainers; [ phreedom domenkozar obadz ]);
```
