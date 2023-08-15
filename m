From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfa2-lib: init at 2.3.3
Date: Tue, 15 Aug 2023 00:51:08 +0000
Message-ID: <249132.rc1294091018@nixpkgs.nixlore.dev>
In-Reply-To: <249132.rc1293912458@nixpkgs.nixlore.dev>
References: <249132@nixpkgs.nixlore.dev> <249132.rc1293912458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249132#discussion_r1294091018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wfa2-lib/default.nix b/pkgs/development/libraries/wfa2-lib/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cmakeFlags = [ "-DOPENMP=${if enableOpenMP then "ON" else "OFF"}" ];
> +
> +  meta = with lib; {
> +    description = "Wavefront alignment algorithm library v2";
> +    homepage = "https://github.com/smarco/WFA2-lib";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rs0vere ];
> +    platforms = platforms.all;

@AndersonTorres  I fixed it, thanks
