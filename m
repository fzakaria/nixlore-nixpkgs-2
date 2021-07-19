From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 19 Jul 2021 12:44:11 +0000
Message-ID: <129359.rc672262936@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.e4e631ebb81d@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.e4e631ebb81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r672262936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/ii/default.nix b/pkgs/applications/networking/irc/ii/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "ii-1.8";
> +  pname = "ii";
> +  version = "1.8";
>  
>    src = fetchurl {
> -    url = "https://dl.suckless.org/tools/${name}.tar.gz";
> +    url = "https://dl.suckless.org/tools/ii-${version}.tar.gz";

```suggestion
    url = "https://dl.suckless.org/tools/${pname}-${version}.tar.gz";
```
