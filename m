From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Mon, 11 Oct 2021 13:07:07 +0000
Message-ID: <98865.rc726101255@nixpkgs.nixlore.dev>
In-Reply-To: <98865.patch.25ffbb973bfc@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.patch.25ffbb973bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r726101255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-next.nix b/pkgs/os-specific/linux/kernel/linux-next.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, buildPackages, fetchurl, perl, buildLinux, modDirVersionArg ? null, lib, date, version, sha256, ... } @ args:
> +
> +with stdenv.lib;

```suggestion
with lib;
```
that will not work anymore.
