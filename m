From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.03] Gnome and Pantheon: install nixos wallpapers
Date: Tue, 09 Jun 2020 13:14:28 +0000
Message-ID: <89763.rc437406736@nixpkgs.nixlore.dev>
In-Reply-To: <89763.patch.f70a5992878d@nixpkgs.nixlore.dev>
References: <89763@nixpkgs.nixlore.dev> <89763.patch.f70a5992878d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89763#discussion_r437406736
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -316,6 +316,8 @@ in
>          gnome-shell
>          gnome-shell-extensions
>          gnome-themes-extra
> +        nixos-artwork.wallpapers.simple-dark-gray
> +        nixos-artwork.wallpapers.simple-dark-gray-bottom

```suggestion
        pkgs.nixos-artwork.wallpapers.simple-dark-gray
        pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom
```

as reported in https://github.com/NixOS/nixpkgs/pull/89881.
