From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Thu, 15 Oct 2020 08:04:48 +0000
Message-ID: <100450.rc505308310@nixpkgs.nixlore.dev>
In-Reply-To: <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r505308310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake ninja yasm ];
> +
> +  buildInputs = [ pkg-config libjpeg openssl libopus ffmpeg alsaLib libpulseaudio ];
> +
> +  postInstall = ''
> +    ln -s $src/src $out/include

Could we copy them to $dev output?
