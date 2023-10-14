From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Sat, 14 Oct 2023 15:29:14 +0000
Message-ID: <260902.rc1359436362@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1359436362
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    make sysconfigdir=/$out/etc/conf.d install
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Makes applications run faster by prefetching binaries and shared objects";
> +    homepage = "http://sourceforge.net/projects/preload";
> +    license = licenses.gpl2;

`gpl2` is deprecated, use `gpl2Only` or `gpl2Plus`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
