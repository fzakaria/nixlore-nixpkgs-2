From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:35:08 +0000
Message-ID: <121780.rc626487533@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.042028278029@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.042028278029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626487533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
>      description = "Simple interprocess messaging system";
>      homepage = "http://www.freedesktop.org/wiki/Software/dbus/";
>      license = licenses.gpl2Plus; # most is also under AFL-2.1
> -    maintainers = with maintainers; [ worldofpeace ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = teams.freedesktop.members ++ (with maintainers; [ ]);
```
