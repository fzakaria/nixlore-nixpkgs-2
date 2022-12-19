From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-gtk-theme: init at unstable-2022-12-09
Date: Mon, 19 Dec 2022 23:35:38 +0000
Message-ID: <206936.rc1052730866@nixpkgs.nixlore.dev>
In-Reply-To: <206936.patch.19ae60662f76@nixpkgs.nixlore.dev>
References: <206936@nixpkgs.nixlore.dev> <206936.patch.19ae60662f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206936#discussion_r1052730866
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-gtk-theme/default.nix b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, gtk-engine-murrine

```suggestion
, gnome-themes-extra
, gtk-engine-murrine
```

It is mentioned in the [README.md](https://github.com/Fausto-Korpsvart/Gruvbox-GTK-Theme#installing-themes) file:

> Before applying the themes you need to check if the Murrine Engine and gnome-themes-extra or gnome-themes-standard packages are already installed on your distro, as it is necessary for the correct rendering of the themes.
