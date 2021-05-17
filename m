From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dynamic-panel-transparency: 35 -> unstable-2021-03-04
Date: Mon, 17 May 2021 00:18:37 +0000
Message-ID: <123185.rc633160908@nixpkgs.nixlore.dev>
In-Reply-To: <123185.patch.ab6a8437f5aa@nixpkgs.nixlore.dev>
References: <123185@nixpkgs.nixlore.dev> <123185.patch.ab6a8437f5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123185#discussion_r633160908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/dynamic-panel-transparency/default.nix b/pkgs/desktops/gnome/extensions/dynamic-panel-transparency/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gnome-shell-extension-dynamic-panel-transparency";
> -  version = "35";
> +  version = "35-unstable-2021-03-04";

```suggestion
  version = "unstable-2021-03-04";
```
