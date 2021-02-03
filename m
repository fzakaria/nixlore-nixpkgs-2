From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Wed, 03 Feb 2021 00:33:06 +0000
Message-ID: <108191.rc569027064@nixpkgs.nixlore.dev>
In-Reply-To: <108191.rc568437225@nixpkgs.nixlore.dev>
References: <108191@nixpkgs.nixlore.dev> <108191.rc568437225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108191#discussion_r569027064
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    atk glibc gdk-pixbuf stdenv.cc.cc ffmpeg
> +    libav_0_8 gtk3 libXtst

Never mind, I forgot that it is ignoring missing deps. It is running as expected. Going to fix it.
