From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Sat, 02 Jan 2021 12:48:07 +0000
Message-ID: <108191.rc550878682@nixpkgs.nixlore.dev>
In-Reply-To: <108191.rc550859760@nixpkgs.nixlore.dev>
References: <108191@nixpkgs.nixlore.dev> <108191.rc550859760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108191#discussion_r550878682
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installPhase = ''
> +    DESKTOP_PATH=$out/share/applications/signumone-ks.desktop
> +
> +    mkdir -p $out/{bin,share/applications}
> +    mv opt/SignumOne-KS/SignumOne-KS.desktop $DESKTOP_PATH
> +    mv opt $out
> +
> +    sed -e "s|\(Exec=\)/opt/SignumOne-KS|\1$out/bin|g" -i $DESKTOP_PATH

Done in force-pushed commit
