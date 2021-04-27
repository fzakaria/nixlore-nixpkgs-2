From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xineLib: 1.2.9 -> 1.2.11
Date: Tue, 27 Apr 2021 13:16:42 +0000
Message-ID: <120641.rc621197986@nixpkgs.nixlore.dev>
In-Reply-To: <120641.patch.220c54fc29a8@nixpkgs.nixlore.dev>
References: <120641@nixpkgs.nixlore.dev> <120641.patch.220c54fc29a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120641#discussion_r621197986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -1,31 +1,23 @@
> [...]
>  , flac, libcaca, libpulseaudio, libmng, libcdio, libv4l, vcdimager
> -, libmpcdec
> +, libmpcdec, ncurses
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "xine-lib-1.2.9";
> +  name = "xine-lib-1.2.11";

```suggestion
  pname = "xine-lib";
  version = "1.2.11";
```
