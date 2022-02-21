From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 21 Feb 2022 22:45:05 +0000
Message-ID: <161280.rc811464062@nixpkgs.nixlore.dev>
In-Reply-To: <161280.patch.826c21549169@nixpkgs.nixlore.dev>
References: <161280@nixpkgs.nixlore.dev> <161280.patch.826c21549169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161280#discussion_r811464062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/2.90.nix b/pkgs/development/libraries/vte/2.90.nix
> @@ -1,14 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  versionMajor = "0.36";
> -  versionMinor = "3";
> -  moduleName   = "vte";
> -
> -  name = "${moduleName}-${versionMajor}.${versionMinor}";
> +  version = "0.36.3";
> +  pname = "vte";

```suggestion
  pname = "vte";
  version = "0.36.3";
```
