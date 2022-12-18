From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Sun, 18 Dec 2022 12:24:14 +0000
Message-ID: <205364.rc1051590583@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1051189958@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1051189958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1051590583
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -4,64 +4,81 @@
> [...]
>    src = fetchFromGitHub {
>      repo = "gtk";
>      owner = "catppuccin";
> -    rev = "v-${version}";
> -    sha256 = "sha256-oTAfURHMWqlKHk4CNz5cn6vO/7GmQJM2rXXGDz2e+0w=";
> +    rev = "v${version}";
> +    sha256 = "sha256-OFJeuwRBjqIGdP1vPX431DtpkPYZPgvUw3KFBrIsWnE=";
> +    fetchSubmodules = true;

> chmod +x the install script

```
› l /tmp/nix-build-catppuccin-gtk-0.4.0.drv-4/source/colloid/install.sh
.r-xr-xr-x 19k nixbld1 17 Dec 14:12  /tmp/nix-build-catppuccin-gtk-0.4.0.drv-4/source/colloid/install.sh
```

It's already executable, so it must be something else.
