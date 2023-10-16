From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 2.3.4 -> 2.3.7, vagrant-libvirt-provider: 0.8.2 -> 0.12.2
Date: Mon, 16 Oct 2023 18:03:30 +0000
Message-ID: <240996.rc1361076891@nixpkgs.nixlore.dev>
In-Reply-To: <240996.patch.0ddd921ebd0c@nixpkgs.nixlore.dev>
References: <240996@nixpkgs.nixlore.dev> <240996.patch.0ddd921ebd0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240996#discussion_r1361076891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -5,9 +5,9 @@
>  let
>    # NOTE: bumping the version and updating the hash is insufficient;
>    # you must use bundix to generate a new gemset.nix in the Vagrant source.
> -  version = "2.3.4";
> +  version = "2.3.7";
>    url = "https://github.com/hashicorp/vagrant/archive/v${version}.tar.gz";
> -  sha256 = "sha256-Q+sUYcbc/SOgw4ZXDmwqh24G0jiLvA8fDJyZ45OqLw8=";
> +  sha256 = "sha256-+oqWMZqnuf9fSpkbd8vzf1SVSdhHN2JLzr76jyAEv0U=";

```suggestion
  hash = "sha256-+oqWMZqnuf9fSpkbd8vzf1SVSdhHN2JLzr76jyAEv0U=";
```
Nit
