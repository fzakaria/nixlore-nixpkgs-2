From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins: replace references to registry.gimp.org
Date: Tue, 10 Nov 2020 21:57:10 +0000
Message-ID: <103348.rc520899531@nixpkgs.nixlore.dev>
In-Reply-To: <103348.patch.5a8b6e4b79b6@nixpkgs.nixlore.dev>
References: <103348@nixpkgs.nixlore.dev> <103348.patch.5a8b6e4b79b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103348#discussion_r520899531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -196,18 +196,18 @@ stdenv.lib.makeScope pkgs.newScope (self: with self; {
> [...]
> +      url = "https://github.com/pixlsus/registry.gimp.org_static/raw/master/registry.gimp.org/files/files/Lightning.scm";
>        sha256 = "c14a8f4f709695ede3f77348728a25b3f3ded420da60f3f8de3944b7eae98a49";
>      };
>    };
>  
>    /* space in name trouble ?
>  
>    rainbowPlasma = scriptDerivation {

Probably time to drop these here as well.
