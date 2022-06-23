From: "0xnook" <0xnook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 23 Jun 2022 15:50:46 +0000
Message-ID: <175379.rc905197255@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc905174340@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc905174340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r905197255
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    ln -s $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/frame.desktop $out/share/applications/frame.desktop
> +    install -m 444 -D ${appimageContents}/frame.png \
> +    $out/share/icons/hicolor/512x512/apps/frame.png

added indentation for the multiline command
