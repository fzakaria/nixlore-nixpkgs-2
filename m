From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Fri, 19 Aug 2022 18:39:47 +0000
Message-ID: <179962.rc950475708@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc950026356@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc950026356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r950475708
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

The wording is sufficiently different from [MIT](https://spdx.org/licenses/MIT.html) that I do not feel comfortable declaring it as such.
