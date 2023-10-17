From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Tue, 17 Oct 2023 01:34:02 +0000
Message-ID: <260902.rc1361412368@nixpkgs.nixlore.dev>
In-Reply-To: <260902.rc1360847932@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.rc1360847932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1361412368
X-GitHub-Login: jian-lin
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

This [should](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) be done but not a must.  Only do so if you are actually willing to maintain this package.
