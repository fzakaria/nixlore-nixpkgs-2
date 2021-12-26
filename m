From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sagetex: init at 3.6
Date: Sun, 26 Dec 2021 20:57:31 +0000
Message-ID: <151876.rc775284243@nixpkgs.nixlore.dev>
In-Reply-To: <151876.patch.35fa5b5ee620@nixpkgs.nixlore.dev>
References: <151876@nixpkgs.nixlore.dev> <151876.patch.35fa5b5ee620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151876#discussion_r775284243
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    path="$out/tex/latex/sagetex"
> +    mkdir -p "$path"
> +    cp -va *.sty *.cfg *.def "$path/"
> +  '';
> +
> +  meta = with lib; {

Please add the `meta.homepage` attribute.
