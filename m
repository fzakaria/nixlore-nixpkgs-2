From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.93.0 -> 2.93.1
Date: Sun, 11 Jul 2021 23:11:15 +0000
Message-ID: <129941.rc667548686@nixpkgs.nixlore.dev>
In-Reply-To: <129941.rc667535159@nixpkgs.nixlore.dev>
References: <129941@nixpkgs.nixlore.dev> <129941.rc667535159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129941#discussion_r667548686
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -26,11 +26,11 @@ let
> [...]
>    pname = "blender";
> -  version = "2.93.0";
> +  version = "2.93.1";
>  
>    src = fetchurl {
>      url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
> -    sha256 = "0f2rpqa39sir6g90khd2d2fs4kss0zhk7vya1nscf5yp8r566fxs";
> +    sha256 = "sha256-IdriOBw/DlpH6B0GKqC1nKnhTZwrIL8U9hkMS20BHNg=";

```
# nix hash to-base32 sha256-IdriOBw/DlpH6B0GKqC1nKnhTZwrIL8U9hkMS20BHNg=
1n0w05nln30ryqaby81bki6y3acwnnh2l1hxx13ml3iz3hwf5ni1
```
