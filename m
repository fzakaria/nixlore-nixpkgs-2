From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: 1.1.3 -> 1.1.4
Date: Mon, 16 Jan 2023 14:20:22 +0000
Message-ID: <208739.rc1071299002@nixpkgs.nixlore.dev>
In-Reply-To: <208739.patch.2dedd1b74305@nixpkgs.nixlore.dev>
References: <208739@nixpkgs.nixlore.dev> <208739.patch.2dedd1b74305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208739#discussion_r1071299002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gsmartcontrol/default.nix b/pkgs/tools/misc/gsmartcontrol/default.nix
> @@ -1,18 +1,22 @@
>  { fetchurl, lib, stdenv, smartmontools, autoreconfHook, gettext, gtkmm3, pkg-config, wrapGAppsHook, pcre-cpp, gnome }:
>  
>  stdenv.mkDerivation rec {
> -  version="1.1.3";
> +  version="1.1.4";
>    pname = "gsmartcontrol";

```suggestion
  pname = "gsmartcontrol";
  version = "1.1.4";
```
