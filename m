From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Mon, 09 Nov 2020 11:47:13 +0000
Message-ID: <102840.rc519748766@nixpkgs.nixlore.dev>
In-Reply-To: <102840.patch.38b041bdf8ee@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev> <102840.patch.38b041bdf8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#discussion_r519748766
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
> @@ -1,32 +1,24 @@
> [...]
>  
> -let
> -  version = "1.9.1";
> -in mkDerivation {
> +mkDerivation {
>    pname = "qtcurve";
> -  inherit version;
> +  version = "1.9.1";

```suggestion
  version = "2020-06-21";
```
For commit https://github.com/KDE/qtcurve/commit/e534cd04e6acc90c105b492f3fcf99cc6155ba15
