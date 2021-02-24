From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 17:25:14 +0000
Message-ID: <114000.rc582153625@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc580452145@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc580452145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r582153625
X-GitHub-Login: worldofpeace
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

Wait... Can we maybe open an issue for that? U probably know about that annoying rule we have with "pname = "something-unstable" and `verison = YYY-MM-DD`. IIRC this is what they do in debian world? Anyways, I think it's worth looking into that but I think it's out of scope of this PR, and I will use what the manual has currently.
