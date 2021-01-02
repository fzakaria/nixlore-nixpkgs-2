From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Sat, 02 Jan 2021 12:48:15 +0000
Message-ID: <108191.rc550878709@nixpkgs.nixlore.dev>
In-Reply-To: <108191.rc550859743@nixpkgs.nixlore.dev>
References: <108191@nixpkgs.nixlore.dev> <108191.rc550859743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108191#discussion_r550878709
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  unpackPhase = ''
> +    dpkg-deb -x ${src} ./
> +  '';
> +
> +  installPhase = ''
> +    DESKTOP_PATH=$out/share/applications/signumone-ks.desktop
> +
> +    mkdir -p $out/{bin,share/applications}

Done
