From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtwidgets: remove builder.sh
Date: Sat, 20 Nov 2021 21:32:13 +0000
Message-ID: <146755.rc753716753@nixpkgs.nixlore.dev>
In-Reply-To: <146755.patch.512fadbc6410@nixpkgs.nixlore.dev>
References: <146755@nixpkgs.nixlore.dev> <146755.patch.512fadbc6410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146755#discussion_r753716753
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/gwt-widgets/default.nix b/pkgs/development/libraries/java/gwt-widgets/default.nix
> @@ -2,13 +2,21 @@
>  
>  stdenv.mkDerivation {
>    name = "gwt-widgets-0.2.0";
> -  builder = ./builder.sh;
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/gwt-widget/gwt-widgets-0.2.0-bin.tar.gz";

```suggestion
    url = "mirror://sourceforge/gwt-widget/gwt-widgets-${version}-bin.tar.gz";
```
