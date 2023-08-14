From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfa2-lib: init at 2.3.3
Date: Mon, 14 Aug 2023 19:59:06 +0000
Message-ID: <249132.rc1293912458@nixpkgs.nixlore.dev>
In-Reply-To: <249132.patch.af89cc1ed7b4@nixpkgs.nixlore.dev>
References: <249132@nixpkgs.nixlore.dev> <249132.patch.af89cc1ed7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249132#discussion_r1293912458
X-GitHub-Login: AndersonTorres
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

```suggestion
    platforms = platforms.linux;
```
