From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 17:15:50 +0000
Message-ID: <163352.rc822892576@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822813019@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822813019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822892576
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --add-flags "-jar $BASEDIR/${pname}.jar" \
> +      --set _JAVA_AWT_WM_NONREPARENTING 1 \
> +      --set AWT_TOOLKIT MToolkit
> +
> +    mkdir -p $out/share/pixmaps
> +    unzip -j lib/ppgd-icones-4.0.jar icones/rfb64.png -d $out/share/pixmaps
> +
> +    install -Dm644 ${desktopItem}/share/applications/irpf.desktop $out/share/applications/irpf.desktop

Done haha.
