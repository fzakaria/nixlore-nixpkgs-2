From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [rose-pine-gtk] unstable-2021-02-22 -> unstable-2022-09-01 (new variants)
Date: Sun, 22 Jan 2023 13:54:31 +0000
Message-ID: <208903.rc1083458262@nixpkgs.nixlore.dev>
In-Reply-To: <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev> <208903.patch.fc0c3f538258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903#discussion_r1083458262
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
> @@ -1,20 +1,20 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  gnome-themes-extra,
> +  gtk-engine-murrine,
> +  gtk_engines,
>  }:
> -
>  stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
