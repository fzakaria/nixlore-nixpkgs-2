From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Thu, 18 Aug 2022 22:43:55 +0000
Message-ID: <179962.rc949659583@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc920013656@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc920013656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r949659583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix
> @@ -0,0 +1,42 @@
> [...]
> +    unzip ${isoents}
> +    sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    platforms = lib.platforms.unix;

No idea what the license is.
