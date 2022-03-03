From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 03 Mar 2022 20:14:52 +0000
Message-ID: <161788.rc819029388@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r819029388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -1,20 +1,21 @@
> [...]
>  mkDerivation rec {
>    pname = "calamares";
> -  version = "3.2.49.1";
> +  version = "3.2.52";
>  
>    # release including submodule
>    src = fetchurl {
>      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/calamares/calamares/releases/download/v${version}/${pname}-${version}.tar.gz";
```
have clicky urls to get there quickly
