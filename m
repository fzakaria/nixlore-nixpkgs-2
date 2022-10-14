From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 14 Oct 2022 00:50:54 +0000
Message-ID: <179962.rc995237350@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc950460344@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc950460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r995237350
X-GitHub-Login: jtojnar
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

I added `licenses.free`.
