From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Wed, 30 Nov 2022 02:27:35 +0000
Message-ID: <193920.rc1035467757@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc1013501732@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc1013501732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r1035467757
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      libpulseaudio
> +      wayland
> +      alsa-lib
> +    ]);
> +  in ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,lib/hmcl-bin}
> +    cp $src $out/lib/hmcl-bin/hmcl-bin.jar

Done.
