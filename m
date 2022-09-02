From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 16:53:40 +0000
Message-ID: <189397.rc961860906@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961860906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
> @@ -45,6 +45,9 @@ stdenv.mkDerivation rec {
>      desktop-file-utils
>      libxml2
>      gobject-introspection # for finding vapi files
> +    # error: Package `...' not found in specified Vala API directories or GObject-Introspection GIR directories
> +    # TODO: the vala setuphook should look for vala filess in targetOffset instead of hostOffset
> +    gsound

Then it should be fixed there.
