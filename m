From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sat, 02 Jul 2022 21:36:16 +0000
Message-ID: <176140.rc912402841@nixpkgs.nixlore.dev>
In-Reply-To: <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r912402841
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    install -m755 VVVVVV $out/bin/${pname}
> +
> +    mkdir -p $out/share/pixmaps
> +    install -D -m644 "$src/desktop_version/icon.ico" "$out/share/pixmaps/VVVVVV.png"
> +
> +    wrapProgram $out/bin/${pname} --add-flags "-assets $dataZip"

Shouldn't it be ${dataZip} instead ?
