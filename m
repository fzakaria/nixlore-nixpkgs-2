From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:21:25 +0000
Message-ID: <126894.rc651379506@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.936168eee567@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.936168eee567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651379506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/flashtool/default.nix b/pkgs/development/mobile/flashtool/default.nix
> @@ -12,11 +12,12 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "flashtool-0.9.14.0";
> +  pname = "flashtool";
> +  version = "0.9.14.0";
>  
>    src = requireFile {
>      url = "http://dfiles.eu/files/n8c1c3pgc";

```suggestion
    url = "https://dfiles.eu/files/n8c1c3pgc";
```

~~That site looks very questionable. I would be for droping this package.~~

```
This file does not exist, the access to the following file is limited or it has been removed due to infringement of copyright. 
```

Lets remove it.
