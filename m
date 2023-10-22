From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Sun, 22 Oct 2023 19:27:39 +0000
Message-ID: <260193.rc1367957560@nixpkgs.nixlore.dev>
In-Reply-To: <260193.patch.2d2465e2399f@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev> <260193.patch.2d2465e2399f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#discussion_r1367957560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
> @@ -1,36 +1,40 @@
> [...]
> -  #
> -  # Sabotage Linux's kernel headers have been modified to be musl compatible
>    pname = "linux-headers";
> -  version = "4.19.88-2";
> +  version = "6.5.6";
>  
>    src = fetchurl {
> -    url = "https://github.com/sabotage-linux/kernel-headers/releases/download/v${version}/linux-headers-${version}.tar.xz";

Can this be collapsed in the previous linux-headers commit?
