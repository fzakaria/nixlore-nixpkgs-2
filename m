From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:22:26 +0000
Message-ID: <126894.rc651379863@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651379863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qmmp/default.nix b/pkgs/applications/audio/qmmp/default.nix
> @@ -29,10 +29,11 @@
> [...]
>  mkDerivation rec {
> -  name = "qmmp-1.4.4";
> +  pname = "qmmp";
> +  version = "1.4.4";
>  
>    src = fetchurl {
> -    url = "http://qmmp.ylsoftware.com/files/${name}.tar.bz2";
> +    url = "http://qmmp.ylsoftware.com/files/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://qmmp.ylsoftware.com/files/${pname}-${version}.tar.bz2";
```
