From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.32.0 -> 1.32.1
Date: Fri, 08 Jan 2021 08:21:02 +0000
Message-ID: <108708.rc553801711@nixpkgs.nixlore.dev>
In-Reply-To: <108708.patch.ac24eaff9e93@nixpkgs.nixlore.dev>
References: <108708@nixpkgs.nixlore.dev> <108708.patch.ac24eaff9e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108708#discussion_r553801711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -48,14 +48,14 @@ let
> [...]
> -  name = "busybox-1.32.0";
> +  name = "busybox-1.32.1";
>  
>    # Note to whoever is updating busybox: please verify that:
>    # nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
>    # still builds after the update.
>    src = fetchurl {
>      url = "https://busybox.net/downloads/${name}.tar.bz2";

```suggestion
    url = "https://busybox.net/downloads/${pname}-$[version}.tar.bz2";
```
