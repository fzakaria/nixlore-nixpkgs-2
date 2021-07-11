From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: 190600-20161030 -> 190700_20210406
Date: Sun, 11 Jul 2021 21:09:46 +0000
Message-ID: <129928.rc667535891@nixpkgs.nixlore.dev>
In-Reply-To: <129928.patch.9d1ef5706ad5@nixpkgs.nixlore.dev>
References: <129928@nixpkgs.nixlore.dev> <129928.patch.9d1ef5706ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129928#discussion_r667535891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -1,32 +1,31 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "portaudio-190600-20161030";
> +  name = "portaudio-190700_20210406";
>  
>    src = fetchurl {
> -    url = "http://www.portaudio.com/archives/pa_stable_v190600_20161030.tgz";
> -    sha256 = "04qmin6nj144b8qb9kkd9a52xfvm0qdgm8bg8jbl7s3frmyiv8pm";
> +    url = "http://files.portaudio.com/archives/pa_stable_v190700_20210406.tgz";

```suggestion
    url = "http://files.portaudio.com/archives/pa_stable_v${190700_20210406}.tgz";
```
