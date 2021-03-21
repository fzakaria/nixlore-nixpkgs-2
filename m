From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma_5_21: add missing dependencies
Date: Sun, 21 Mar 2021 02:00:45 +0000
Message-ID: <117086.rc598207311@nixpkgs.nixlore.dev>
In-Reply-To: <117086.patch.ada84e8ba823@nixpkgs.nixlore.dev>
References: <117086@nixpkgs.nixlore.dev> <117086.patch.ada84e8ba823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117086#discussion_r598207311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/sddm-kcm.nix b/pkgs/desktops/plasma-5/sddm-kcm.nix
> @@ -1,17 +1,36 @@
> [...]
> -    libpthreadstubs libXcursor libXdmcp
> -    qtquickcontrols2 qtx11extras
> -    karchive ki18n kio knewstuff
> +    libpthreadstubs
> +    libXcursor
> +    libXdmcp
> +    qtquickcontrols2
> +    qtx11extras

qtx11extras, kcmutils and kdeclarative added.
