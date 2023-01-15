From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [rose-pine-gtk] unstable-2021-02-22 -> unstable-2022-09-01 (new variants)
Date: Sun, 15 Jan 2023 00:49:54 +0000
Message-ID: <208903.rc1070468362@nixpkgs.nixlore.dev>
In-Reply-To: <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev> <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903#discussion_r1070468362
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
> @@ -1,20 +1,20 @@
> [...]
> +  gtk-engine-murrine,
> +  gtk_engines,
>  }:
> -
>  stdenv.mkDerivation rec {
> -  pname = "rose-pine-gtk-theme";
> -  version = "unstable-2021-02-22";
> +  pname = "rose-pine-${variant}-gtk-theme";

```suggestion
  pname = "rose-pine-gtk-theme";
```
