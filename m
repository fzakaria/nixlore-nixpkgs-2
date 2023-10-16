From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 16 Oct 2023 15:20:14 +0000
Message-ID: <260902.rc1360847932@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1360847932
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description =
> +      "Makes applications run faster by prefetching binaries and shared objects";
> +    homepage = "http://sourceforge.net/projects/preload";
> +    license = licenses.gpl2;
> +    platforms = lib.platforms.unix;
> +    maintainers = with maintainers; [ ];

Please add yourself as a maintainer (or someone else if you don't want to).
