From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:24:52 +0000
Message-ID: <126894.rc651380644@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651380644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cdparanoia/default.nix b/pkgs/applications/audio/cdparanoia/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "cdparanoia-III-10.2";
> +  pname = "cdparanoia-III";
> +  version = "10.2";
>  
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/cdparanoia/${name}.src.tgz";
> +    url = "http://downloads.xiph.org/releases/${pname}/${pname}-${version}.src.tgz";

```suggestion
    url = "https://downloads.xiph.org/releases/${pname}/${pname}-${version}.src.tgz";
```
