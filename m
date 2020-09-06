From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: init at 2020.10.111
Date: Sun, 06 Sep 2020 20:59:58 +0000
Message-ID: <97055.rc484113447@nixpkgs.nixlore.dev>
In-Reply-To: <97055.rc484078512@nixpkgs.nixlore.dev>
References: <97055@nixpkgs.nixlore.dev> <97055.rc484078512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97055#discussion_r484113447
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/pixmaps $out/share/licenses/${name}
> +    cp ${appimageContents}/p3x-onenote.png $out/share/pixmaps/
> +    cp ${appimageContents}/p3x-onenote.desktop $out
> +    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/${name}/LICENSE

rather than keeping both I've simply the binary to p3x-onenote as I thought keeping both was confusing?
