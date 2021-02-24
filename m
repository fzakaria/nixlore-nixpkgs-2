From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 17:33:09 +0000
Message-ID: <114000.rc582159631@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc580452145@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc580452145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r582159631
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,119 @@
> [...]
> +, cairo
> +, libdrm
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "plymouth";
> -  version = "0.9.4";
> +  version = "2020-12-07";

~~But you haven’t changed `pname` to `"plymouth-unstable"`, so the monotonicity problem is in scope for this PR.~~

Edit: never mind, GitHub just wasn’t showing that you changed this later.
