From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors init at 1.0
Date: Tue, 16 Mar 2021 23:17:06 +0000
Message-ID: <107609.rc595604259@nixpkgs.nixlore.dev>
In-Reply-To: <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
References: <107609@nixpkgs.nixlore.dev> <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107609#discussion_r595604259
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursors/default.nix b/pkgs/data/icons/vimix-cursors/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    install -dm 0755 $out/share/icons
> +    cp -pr dist $out/share/icons/Vimix-cursors
> +    cp -pr dist-white $out/share/icons/Vimix-cursors-white
> +  '';
> +
> +  meta = with stdenv.lib; {

trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
