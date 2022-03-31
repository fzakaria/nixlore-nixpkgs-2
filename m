From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pscircle, template-glib: move meson to nativeBuildInputs
Date: Thu, 31 Mar 2022 08:48:54 +0000
Message-ID: <166511.rc839342148@nixpkgs.nixlore.dev>
In-Reply-To: <166511.patch.c611bdf21f12@nixpkgs.nixlore.dev>
References: <166511@nixpkgs.nixlore.dev> <166511.patch.c611bdf21f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166511#discussion_r839342148
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pscircle/default.nix b/pkgs/os-specific/linux/pscircle/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1sm99423hh90kr4wdjqi9sdrrpk65j2vz2hzj65zcxfxyr6khjci";
>    };
>  
> +  nativeBuildInputs = [ meson ];
>    buildInputs = [
> -      meson
>        pkg-config
>        cairo

Looks like just cairo belongs to `buildInputs`
