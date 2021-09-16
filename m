From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chonburi-font: init at unstable-2021-09-15
Date: Thu, 16 Sep 2021 18:15:51 +0000
Message-ID: <138131.rc710363844@nixpkgs.nixlore.dev>
In-Reply-To: <138131.patch.1490399beb41@nixpkgs.nixlore.dev>
References: <138131@nixpkgs.nixlore.dev> <138131.patch.1490399beb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138131#discussion_r710363844
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kanit/default.nix b/pkgs/data/fonts/kanit/default.nix
> @@ -12,12 +12,16 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/share/doc/${pname}/css/ $out/share/fonts/{opentype,truetype}
>  
>      cp $src/OFL.txt $src/documentation/{BRIEF.md,features.html} $out/share/doc/${pname}
>      cp $src/documentation/css/fonts.css $out/share/doc/${pname}/css
>      cp $src/fonts/otf/*.otf $out/share/fonts/opentype
>      cp $src/fonts/ttf/*.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall

seems unrelated, maybe this should be in a separate commit or a separate pull request?
