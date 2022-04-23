From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove samuelgrf from maintainers
Date: Sat, 23 Apr 2022 01:08:43 +0000
Message-ID: <169856.rc856731050@nixpkgs.nixlore.dev>
In-Reply-To: <169856.patch.9e26e53a66fa@nixpkgs.nixlore.dev>
References: <169856@nixpkgs.nixlore.dev> <169856.patch.9e26e53a66fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169856#discussion_r856731050
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard-x11/default.nix b/pkgs/tools/wayland/wl-clipboard-x11/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      description = "A wrapper to use wl-clipboard as a drop-in replacement for X11 clipboard tools";
>      homepage = "https://github.com/brunelli/wl-clipboard-x11";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ samuelgrf ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ artturin ];
```
