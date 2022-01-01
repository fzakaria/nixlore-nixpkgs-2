From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: init at 2.839
Date: Sat, 01 Jan 2022 14:30:15 +0000
Message-ID: <152744.rc777113251@nixpkgs.nixlore.dev>
In-Reply-To: <152744.rc777108332@nixpkgs.nixlore.dev>
References: <152744@nixpkgs.nixlore.dev> <152744.rc777108332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152744#discussion_r777113251
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tlauncher/default.nix b/pkgs/games/tlauncher/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  inherit version;
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir $out/{bin,share/applications} -p
> +    cp ${fhs}/bin/tlauncher $out/bin
> +    cp ${desktopItem}/share/applications/* $out/share/applications

for some reason it's not working

i will do a more deep look later

happy new year
