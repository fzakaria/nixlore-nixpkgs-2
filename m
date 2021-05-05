From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:39:02 +0000
Message-ID: <121780.rc626489729@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.042028278029@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.042028278029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626489729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -116,6 +116,6 @@ stdenv.mkDerivation rec {
>      description = "A toolkit for defining and handling the policy that allows unprivileged processes to speak to privileged processes";
>      license = licenses.gpl2;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ worldofpeace ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = teams.freedesktop.members ++ (with maintainers; [ ]);
```
