From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pscircle, template-glib: move meson to nativeBuildInputs
Date: Thu, 31 Mar 2022 18:41:15 +0000
Message-ID: <166511.rc839915823@nixpkgs.nixlore.dev>
In-Reply-To: <166511.patch.c611bdf21f12@nixpkgs.nixlore.dev>
References: <166511@nixpkgs.nixlore.dev> <166511.patch.c611bdf21f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166511#discussion_r839915823
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pscircle/default.nix b/pkgs/os-specific/linux/pscircle/default.nix
> @@ -11,12 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1sm99423hh90kr4wdjqi9sdrrpk65j2vz2hzj65zcxfxyr6khjci";
>    };
>  
> -  buildInputs = [

It would also be nice to preserve the formatting (i.e. one dependency per-line).
