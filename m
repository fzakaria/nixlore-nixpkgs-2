From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 19 Aug 2022 18:21:58 +0000
Message-ID: <179962.rc950460079@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc950026356@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc950026356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r950460079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "DTD schemas for SGML variant of DocBook ${version}";
> +    maintainers = [ ];

I am sorry that it takes so long, I am trying my best to speed it up, but we can't expect everyone to follow the rules if we don't do it ourselves.

Arch and freebsd have MIT so I would just go with that and be done.

https://github.com/archlinux/svntogit-packages/blob/packages/docbook-sgml/trunk/PKGBUILD
https://cgit.freebsd.org/ports/plain/textproc/docbook-sgml/Makefile
