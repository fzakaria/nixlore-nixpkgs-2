From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnome shell extensions: improvements
Date: Mon, 22 Nov 2021 11:35:43 +0000
Message-ID: <146953.rc754186545@nixpkgs.nixlore.dev>
In-Reply-To: <146953.rc753885449@nixpkgs.nixlore.dev>
References: <146953@nixpkgs.nixlore.dev> <146953.rc753885449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146953#discussion_r754186545
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30882,7 +30882,9 @@ with pkgs;
>    inherit (callPackage ../desktops/gnome/extensions { })
>      gnomeExtensions
>      gnome38Extensions
> -    gnome40Extensions;
> +    gnome40Extensions
> +    gnome41Extensions

You could add a line to the [README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/README.md) which should decrease the chance of it being forgotten.
