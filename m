From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 17:10:15 +0000
Message-ID: <115121.rc588483490@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc587945185@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc587945185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588483490
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ ffmpeg libjpeg libpng ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make DESTDIR="$out" libdir="/lib" install

Thanks for the tip!
