From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtdragdrop: remove builder.sh
Date: Sat, 20 Nov 2021 21:34:00 +0000
Message-ID: <146754.rc753716911@nixpkgs.nixlore.dev>
In-Reply-To: <146754.patch.ea6fb1e297fc@nixpkgs.nixlore.dev>
References: <146754@nixpkgs.nixlore.dev> <146754.patch.ea6fb1e297fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146754#discussion_r753716911
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/gwt-dragdrop/default.nix b/pkgs/development/libraries/java/gwt-dragdrop/default.nix
> @@ -2,13 +2,23 @@
>  
>  stdenv.mkDerivation {
>    name = "gwt-dnd-2.6.5";
> -  builder = ./builder.sh;
>  
>    src = fetchurl {
>      url = "http://gwt-dnd.googlecode.com/files/gwt-dnd-2.6.5.jar";

```suggestion
    url = "http://gwt-dnd.googlecode.com/files/gwt-dnd-${version}.jar";
```
