From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvmet-cli: init at 0.7
Date: Wed, 03 Mar 2021 00:47:35 +0000
Message-ID: <114928.rc586020276@nixpkgs.nixlore.dev>
In-Reply-To: <114928.patch.9c60e2be3d9d@nixpkgs.nixlore.dev>
References: <114928@nixpkgs.nixlore.dev> <114928.patch.9c60e2be3d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114928#discussion_r586020276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvmet-cli/default.nix b/pkgs/os-specific/linux/nvmet-cli/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, python3Packages, fetchurl }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "nvmet-cli";
> +  version = "0.7";
> +
> +  src = fetchurl {
> +    url = "ftp://ftp.infradead.org/pub/nvmetcli/nvmetcli-0.7.tar.gz";

```suggestion
    url = "ftp://ftp.infradead.org/pub/nvmetcli/nvmetcli-${version}.tar.gz";
```
