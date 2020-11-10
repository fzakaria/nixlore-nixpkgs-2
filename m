From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins: replace references to registry.gimp.org
Date: Tue, 10 Nov 2020 22:34:31 +0000
Message-ID: <103348.rc520917387@nixpkgs.nixlore.dev>
In-Reply-To: <103348.rc520899531@nixpkgs.nixlore.dev>
References: <103348@nixpkgs.nixlore.dev> <103348.rc520899531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103348#discussion_r520917387
X-GitHub-Login: erictapen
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

I removed rainbowPlasma and lightningGate but would rather not go too far into cleaning up gimpPlugins. I'm currently only interested in maintaining glimpsePlugins, sorry.
